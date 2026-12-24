from __future__ import annotations

import argparse
import hashlib
import io
import json
import statistics
import sys
import time
from pathlib import Path
from zipfile import ZipFile

import hd2_archive as ar  # noqa: E402

HERE = Path(__file__).resolve().parent
LUA_TYPE = ar.LUA_TYPE
ENTRY = "mods/codex/cod20_kill_feedback"
ART = "mods/codex/cod20_feedback_art_v060"
APPEARANCE = "mods/codex/cod20_appearance_menu_v069"
COUNTER = "mods/codex/mw_cod16_counter_v0479/data"
GLOW = "mods/codex/mw_killchains_glow_v0479/data"
DRAW_KEYS = {"rect_create", "rect_update", "rect_destroy", "bitmap_create", "bitmap_update",
             "bitmap_destroy", "triangle_create", "triangle_destroy", "gui_move",
             "canvas_image", "canvas_clear", "canvas_destroy"}


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def read_layer(z: ZipFile, member: str):
    gpu_member = member + ".gpu_resources"
    main = z.read(member)
    gpu = z.read(gpu_member) if gpu_member in z.namelist() else b""
    return ar.read_archive(main, gpu)


def lua_payload(resources, want_path=None):
    for (kind, _hid), (body, _gpu) in resources.items():
        if kind != LUA_TYPE or len(body) < 9:
            continue
        length, enc = int.from_bytes(body[:4], "little"), int.from_bytes(body[4:8], "little")
        text = body[8:]
        if length != len(text) or enc != 2:
            continue
        if want_path is None or _hid == ar.resource_hash(want_path):
            return text
    raise KeyError(want_path or "lua")


def load_inputs(source_override=None, zip_path=None):
    zip_file = Path(zip_path)
    raw_zip = zip_file.open('rb').read()
    with ZipFile(io.BytesIO(raw_zip)) as z:
        cod = read_layer(z, "COD20/9ba626afa44a3aa3.patch_0")
        source = lua_payload(cod, ENTRY)
        shared = read_layer(z, "SharedArt60/9ba626afa44a3aa3.patch_8")
        art = lua_payload(shared, ART)
        feed = "mods/codex/mw_personal_feed"
        appearance = lua_payload(read_layer(z, "Appearance68/9ba626afa44a3aa3.patch_10"), APPEARANCE)
        counter = lua_payload(read_layer(z, "COD16Counter/9ba626afa44a3aa3.patch_13"), COUNTER)
        glow = lua_payload(read_layer(z, "KillChainsGlow/9ba626afa44a3aa3.patch_12"), GLOW)
    if source_override:
        source = Path(source_override).open('rb').read()
    prefix = (HERE / "caption_switch.lua").open('rb').read().decode('utf-8')
    prefix = prefix.split("local M=assert(loadstring(source))()", 1)[0]
    parts = [(HERE / "perf_engine_boundary.lua").open('rb').read().decode('utf-8'),
             "DEBUG=debug; XPCALL=xpcall", prefix,
             (HERE / "replay.lua").open('rb').read().decode('utf-8')]
    script = "\n".join(parts)
    return {
        "zip_sha256": sha(raw_zip),
        "script": script.encode(),
        "options": (HERE / "mdl_options_dev21.lua").open('rb').read(),
        "source": source,
        "modules": {feed: lua_payload(shared, feed), ART: art, APPEARANCE: appearance, COUNTER: counter, GLOW: glow},
    }


def make_runtime(vm: str, inputs):
    if vm == "luajit":
        from lupa.luajit21 import LuaRuntime
    else:
        from lupa.lua51 import LuaRuntime
    rt = LuaRuntime(encoding=None)
    for path, payload in inputs["modules"].items():
        rt.globals().package.preload[path.encode()] = rt.compile(payload, name='@'+path)
    return rt


def from_lua(value):
    if isinstance(value, dict):
        return {from_lua(k): from_lua(v) for k, v in value.items()}
    if hasattr(value, "items"):
        return {from_lua(k): from_lua(v) for k, v in value.items()}
    if isinstance(value, (list, tuple)):
        return [from_lua(v) for v in value]
    if isinstance(value, bytes):
        return value.decode("utf-8", "replace")
    return value


