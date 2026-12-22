"""Project-local I/O. Never overwrite a build, source or report."""
from pathlib import Path
import os,sys,hashlib,json,uuid,datetime,re,io,zipfile,struct,itertools
if not __debug__:raise SystemExit("Assertions required")
ROOT=Path(__file__).absolute().parent
CASE='mw-feedback'
W=ROOT/'.mw'
A=W/'audit'
# The checkout is the input boundary. Refuse in-place use inside HD2 data and
# protected HD2_modtest areas, even if a user copied the checkout there.
for parent in (ROOT,*ROOT.parents):
    if parent.name.casefold()=='data' and parent.parent.name.casefold()=='helldivers 2':
        raise SystemExit('Protected game folder')
    if parent.name.casefold()=='hd2_modtest' and not ROOT.is_relative_to(parent/'work'):
        raise SystemExit('Use a separate checkout under work')
def check(p):
    p=Path(p)
    assert p.is_absolute() and '..' not in p.parts and p.is_relative_to(ROOT)
    for q in [*reversed(p.parents),p]:
        if os.path.lexists(q):
            s=q.lstat()
            assert not s.st_file_attributes&1024 and (q.is_dir() or s.st_nlink==1),q
    assert p.resolve(strict=False)==p
    return p
def allowed(p):
    p=check(p)
    assert p.is_relative_to(W)
    for s in p.relative_to(ROOT).parts:
        assert s and not any(c in s for c in ':*?"<>|') and not s.endswith((' ','.')) and not Path(s).is_reserved()
    return p
def mkdir(p):
    p=allowed(p)
    if not p.exists():
        if not p.parent.exists():mkdir(p.parent)
        allowed(p).mkdir()
    return allowed(p)
def read(p):
    with check(p).open('rb') as f:return f.read()
def sha(b):return hashlib.sha256(b).hexdigest()
def info(p,b):return dict(path=str(p),size=len(b),sha256=sha(b))
def encode(x):return json.dumps(x,ensure_ascii=False,separators=(',',':')).encode()
def now():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def emit(row):
    mkdir(A)
    with allowed(A/'changes.jsonl').open('ab') as f:f.write(encode(dict(row,timestamp_utc=now()))+b'\n')
def save(p,b,operation='create',before=None,sources=None,note='Independent MDL project',resource=None):
    p=allowed(p)
    assert not p.exists(),p
    mkdir(p.parent)
    src=dict(original_path=before['path'] if before else None,source_bundle=sources or [])
    if not sources:src['source_bundle_not_applicable_reason']='project file, tool or outer container'
    row=dict(schema_version=1,build_id=BUILD,change_id=uuid.uuid4().hex,operation=operation,source=src,before=before,after=info(p,b),resource=resource or dict(resource_type='project or container',resource_path=str(p),unknown_reason='no individual ID'),changes=[note],tool=TOOL)
    emit(dict(row,stage='planned',validation=dict(status='pending')))
    try:
        with allowed(p).open('xb') as f:f.write(b)
        assert read(p)==b
    except BaseException as e:
        emit(dict(row,stage='failed',validation=dict(status='failed',error=str(e)),after=info(p,read(p)) if p.is_file() else None))
        raise
    emit(dict(row,stage='completed',validation=dict(status='passed',checks=['byte readback'])))
def batch(records,action):
    # Each resource is recorded separately. Only the append-only log is reopened.
    def log(stage,error=''):
        with allowed(A/'changes.jsonl').open('ab') as f:
            for r in records:
                f.write(encode(dict(r,schema_version=1,build_id=BUILD,tool=TOOL,stage=stage,timestamp_utc=now(),validation=dict(status={'planned':'pending','completed':'passed','failed':'failed'}[stage],error=error)))+b'\n')
    log('planned')
    try:action()
    except BaseException as e:log('failed',repr(e));raise
    log('completed')
def res(k,name=None):
    return dict(type_id='%016x'%k[0],resource_id='%016x'%k[1],resource_type={0xa14e8dfa2cd117e2:'Lua',0xcd4238c6a0c69e32:'Texture',0xeac0b497876adedf:'Material'}.get(k[0],'opaque'),resource_path=name,unknown_reason=None if name else 'identified by ID only')
def meta(p,main,gpu):
    return dict(path=str(p),sha256=sha(main+gpu),main_length=len(main),gpu_length=len(gpu))
BUILD='bootstrap-170'
TOOL=dict(name='MW MDL standalone',version='1',command_or_action='extract and verify 0.4.170')
