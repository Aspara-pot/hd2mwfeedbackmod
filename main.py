"""Rebuild MW from the checked-out tree only. Python -I -B main.py build."""
import sys,os
from pathlib import Path
if not sys.flags.isolated or not sys.dont_write_bytecode or not __debug__:
    raise SystemExit('Use python -I -B main.py ... (no -O)')
P=Path(__file__).absolute().parent
sys.path.insert(0,str(P))
import guard as io_guard
from guard import *
assert check(P)==ROOT and check(W)==W
import argparse
cli=argparse.ArgumentParser()
cli.add_argument('action',choices=['build','verify','test','all'])
cli.add_argument('--id',required=True)
cli.add_argument('--development',action='store_true',help='Allow source changes. No release output.')
args=cli.parse_args()
assert re.fullmatch('[A-Za-z][A-Za-z0-9_-]{0,48}',args.id)
out=W/'builds'/args.id
io_guard.BUILD=CASE+'-'+args.id
io_guard.TOOL=dict(name='main.py',version='1',source_sha256=sha(read(P/'main.py')),command_or_action=sys.argv[1:])
# Reject historical input access, arbitrary sibling projects and unrelated writes.
def restrict(event,args):
    if event!='open' or not isinstance(args[0],(str,bytes)):return
    p=Path(os.fsdecode(args[0])).absolute()
    writing=bool(args[2] & (os.O_WRONLY|os.O_RDWR|os.O_APPEND|os.O_CREAT|os.O_TRUNC))
    if writing:
        allowed(p)
        assert p.is_relative_to(out) or p==A/'changes.jsonl',p
    elif p.is_relative_to(ROOT):
        check(p)
        assert (not p.is_relative_to(W) and not p.is_relative_to(P/'.git')) or p.is_relative_to(out) or p==A/'changes.jsonl',p
    else:
        assert any(p.is_relative_to(Path(d)) for d in (sys.base_prefix,sys.prefix)),p
sys.addaudithook(restrict)
for name in ['guard.py','hd2_archive.py','package_checks.py']:check(P/name)
import hd2_archive as ar
from package_checks import inspect_archive
from lupa import lua51,luajit21
layout=json.loads(read(P/'layout.json'))
pins=json.loads(read(P/'baseline.json'))
assert set(layout)=={'en','zh-CN'}
release=json.loads(read(P/'release.json'))
version=release['version']
assert re.fullmatch(r'(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)',version)
assert release['loader']=='MDL'
for item in ('layout.json','baseline.json','guard.py','tools.lock.json'):
    assert sha(read(P/item))==release['locks'][item],item
for lang,cfg in layout.items():
    assert cfg['sha256']==release['packages'][lang]
    assert json.loads(read(P/cfg['docs']['BUILD.json']))['version']==version
    assert json.loads(read(P/cfg['docs']['manifest.json']))['Name'].endswith('v'+version)
for rel,h in json.loads(read(P/'tools.lock.json')).items():
    assert not Path(rel).is_absolute() and (P/rel).is_relative_to(P)
    assert sha(read(P/rel))==h,rel
def local(name):
    p=P/name
    assert p.is_relative_to(P) and not Path(name).is_absolute()
    return check(p)
def content(name):
    b=read(local(name))
    if not args.development:assert sha(b)==pins[name],name
    return b
def package(lang):
    n=layout[lang]['filename']
    assert n==f'MW2019-2023-Kill-Feedback-v{version}-{lang}.zip'
    return out/n
def compile_lua(v,k):
    assert not v.startswith((b'\xef\xbb\xbf',b'\x1b')) and b'\0' not in v
    v.decode('utf8')
    if k==ar.resource_hash('mods/codex/cod20_kill_feedback'):
        assert v.startswith(b'-- HD2-Addon: mods/codex/cod20_kill_feedback')
        assert b'MDL3' in v and b'HD2Data' in v
        assert not re.search(rb"""(?:require|rawget)\s*\([^)\n]*['"](?:BSL|HD2Runtime)['"]""",v)
    assert b'ffi.cdef' not in v and b'ffi.C.' not in v
    for vm in [lua51,luajit21]:
        vm.LuaRuntime(encoding=None).compile(v)
def inputs(layer):
    files=[];rr={}
    if layer['assets']:
        name=layer['assets'];a=content(name);g=content(name+'.gpu_resources')
        rr=inspect_archive(a,g,b'',True)
        assert all(k[0]!=ar.LUA_TYPE for k in rr)
        files=[dict(info(local(n),v),role=r)for n,v,r in [(name,a,'TOC'),(name+'.gpu_resources',g,'GPU')]]
    if layer.get('overlay'):
        # Two COD16 caption textures. Keep original material bindings and resource count.
        overlay=layer['overlay']
        toc=content(overlay)
        gpu=content(overlay+'.gpu_resources')
        glyphs=inspect_archive(toc,gpu,b'',True)
        expected={(ar.TEXTURE_TYPE,ar.resource_hash('mods/codex/mw_caption_v04153/classic_'+ch+'/tex'))
                  for ch in ('574f','58de')}
        assert set(glyphs)==expected and expected<=rr.keys()
        rr.update(glyphs)
        files.extend([dict(info(local(overlay),toc),role='caption TOC'),
                      dict(info(local(overlay+'.gpu_resources'),gpu),role='caption GPU')])
    for key,path in layer['lua'].items():
        v=content(path);rr[ar.LUA_TYPE,int(key,16)]=ar.lua_resource(v),b''
    assert len(rr)==layer['count']
    return rr,files
def inspect(lang,raw):
    cfg=layout[lang];lua_by_group={};calls={};count=0;nr=0
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        assert z.namelist()==list(cfg['members'])
        for name in z.namelist():
            assert not re.search(r'(?i)\.(exe|dll|js|bat|cmd|py|vbs|ps1|lua)$',name)
            assert '..' not in name.split('/') and not name.startswith('/') and '\\' not in name and ':' not in name
            if name not in cfg['layers'] and not name.endswith(('.stream','.gpu_resources')):assert name in cfg['docs']
            if not args.development and name in cfg['docs']:assert sha(z.read(name))==cfg['members'][name]['sha256'],name
        for name,path in cfg['docs'].items():assert z.read(name)==content(path)
        for m,layer in cfg['layers'].items():
            group=m.split('/')[0];ids=lua_by_group.setdefault(group,set());need=calls.setdefault(group,set())
            triple=[z.read(m+suffix) for suffix in ('','.gpu_resources','.stream')]
            if not args.development:
                for suffix,part in zip(('', '.gpu_resources','.stream'),triple):
                    assert sha(part)==cfg['members'][m+suffix]['sha256'],m+suffix
            rr=inspect_archive(*triple,True)
            assert not triple[2] and rr==inputs(layer)[0],m
            count+=len(rr)
            for (ty,k),(b,gpu) in rr.items():
                if ty!=ar.LUA_TYPE:continue
                v=b[8:];compile_lua(v,k);ids.add(k);nr+=1
                for s in re.findall(rb"""require\s*\(\s*['"](mods/[^'"]+)""",v):
                    need.add(ar.resource_hash(s.decode()))
        man=json.loads(z.read('manifest.json'))
        assert man['IconPath'] in z.namelist() and z.read('README.txt').strip()
        assert man['Guid']==json.loads(content(cfg['docs']['manifest.json']))['Guid']
        combos=0
        for selection in itertools.product(*(x['SubOptions'] for x in man['Options'])):
            groups=set.union(*(set(s['Include']) for s in selection))
            assert "SharedData95" in groups and "StructureFlag" not in groups
            assert sum(0xef3f5e6a973bbde0 in lua_by_group[g] for g in groups)==1
            available=set.union(*(lua_by_group[g] for g in groups))
            assert set.union(*(calls[g] for g in groups))<=available
            for mod in ['mw_bitmap_profile_r20','cod20_appearance_menu_v069']:
                assert ar.resource_hash('mods/codex/'+mod) in available
            assert (ar.resource_hash('mods/codex/mw_cod16_counter_v0479/data') in available)==('COD16Counter' in groups)
            combos+=1
        assert (combos,count,nr)==(18,37376,12)
    if not args.development:assert sha(raw)==cfg['sha256'],sha(raw)
    return dict(lang=lang,zip=info(package(lang),raw),exact=sha(raw)==cfg['sha256'],resources=count,modules=nr,combinations=combos)
def rebuild(lang):
    cfg=layout[lang];target=package(lang);buf=io.BytesIO()
    changes=[];pending={}
    with zipfile.ZipFile(buf,'w') as z:
        for m,attrs in cfg['members'].items():
            if m in cfg['docs']:b=content(cfg['docs'][m])
            elif m in cfg['layers']:
                layer=cfg['layers'][m];rr,files=inputs(layer)
                for k,(main,gpu) in rr.items():
                    lua=k[0]==ar.LUA_TYPE
                    src=layer['lua']['%016x'%k[1]] if lua else layer['assets']
                    if layer.get('overlay') and k[0]==ar.TEXTURE_TYPE and any(
                            k[1]==ar.resource_hash('mods/codex/mw_caption_v04153/classic_'+ch+'/tex')
                            for ch in ('574f','58de')):
                        src=layer['overlay']
                    tag='::%016x/%016x'%k
                    origin=info(P/src,main[8:]) if lua else meta(str(P/src)+tag,main,gpu)
                    changes.append(dict(change_id=uuid.uuid4().hex,operation='repack',resource=res(k),source=dict(original_path=str(P/src),source_bundle=[dict(origin,role='Lua source')] if lua else files,logical_package_id='9ba626afa44a3aa3'),before=origin,after=meta(str(target)+'::'+m+tag,main,gpu),changes=['Restore Lua header' if lua else 'Preserve main and GPU segments']))
                b,g=ar.make_resource_archive(rr)
                pending[m+'.gpu_resources']=g;pending[m+'.stream']=b''
            else:b=pending.pop(m)
            zi=zipfile.ZipInfo(m,tuple(attrs['date']));zi.create_system=attrs['system'];zi.external_attr=attrs['attr']
            z.writestr(zi,b,compress_type=zipfile.ZIP_DEFLATED,compresslevel=6)
    assert not pending
    raw=buf.getvalue()
    def publish():
        result=inspect(lang,raw)
        save(target,raw,'repack',info(P/'layout.json',read(P/'layout.json')),note='Standalone build from verified layers')
        assert sha(read(target))==result['zip']['sha256']
        print(lang,result,flush=True)
    batch(changes,publish)
if args.action in ('build','all'):
    assert not out.exists(),'choose a new build id'
    mkdir(out)
    save(out/'sources.json',encode({n:sha(content(n)) for n in pins}))
    for lang in layout:rebuild(lang)
elif not out.is_dir():raise SystemExit('Unknown build')
assert json.loads(read(out/'sources.json'))=={n:sha(content(n)) for n in pins},'source tree differs from build'
report=dict(version=version,loader='MDL',tool=io_guard.TOOL,python=sys.version,exact_required=not args.development,game_verified=False,build_id=args.id,packages=[])
for lang in layout:report['packages'].append(inspect(lang,read(package(lang))))
if args.action in ('all','test'):
    import offline
    report['offline']=offline.run(P,package)
save(out/(args.action+'-'+uuid.uuid4().hex[:10]+'.json'),encode(report))
print('PASS',args.action,args.id,flush=True)
