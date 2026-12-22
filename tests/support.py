from pathlib import Path
from guard import read
WORK=Path(__file__).parent
PROFILE='mods/codex/mw_bitmap_profile_r20'
STATIC='mods/codex/mw_static_data_v0495/data'
ALIASES='mods/codex/mw_texture_aliases_v0495/data'
SHARED_MEMBER='SharedData95/9ba626afa44a3aa3.patch_15'
TIERS=('1080p','2K','4K')
def stage(lang):return package(lang)
