"""Verified local build and staging. Never pushes or creates a GitHub release."""
import sys, subprocess, hashlib, json, re, argparse, platform
from pathlib import Path
if not sys.flags.isolated or not sys.dont_write_bytecode or not __debug__:
    raise SystemExit('Use python -I -B pipeline.py ...')
P=Path(__file__).absolute().parent
sys.path.insert(0,str(P))
import guard as g
import lupa
def require(ok,why):
    if not ok:raise SystemExit(why)
def git(*args):
    return subprocess.check_output(['git','--no-optional-locks','-c','core.fsmonitor=false',*args],
                                   cwd=P,encoding='utf-8').strip()
def clean(tag):
    require(Path(git('rev-parse','--show-toplevel')).resolve()==P,'Wrong repository')
    require(not git('status','--porcelain','--untracked-files=all'),'Commit or review local changes first')
    head=git('rev-parse','HEAD')
    require(git('rev-parse','--verify','refs/tags/'+tag+'^{commit}')==head,'Tag does not point to HEAD')
    return head
def preflight(dev=False):
    g.check(P)
    require(platform.python_implementation()=='CPython' and sys.version_info[:3]==(3,12,10)
            and sys.maxsize>2**32 and lupa.__version__=='2.8','Use CPython 3.12.10 x64 + lupa 2.8')
    r=json.loads(g.read(P/'release.json'))
    require(re.fullmatch(r'\d+\.\d+\.\d+',r['version']) and r['loader']=='MDL','Invalid version or loader')
    for k,h in r['locks'].items():
        require(g.sha(g.read(P/k))==h,'Lock mismatch: '+k)
    pins=json.loads(g.read(P/'baseline.json'))
    import zlib
    rel='assets/Bitmap4K/9ba626afa44a3aa3.patch_14.static.gpu_resources'
    if not g.check(P/rel).exists():
        payload=g.read(P/(rel+'.zlib'))
        require(g.sha(payload)=='babaf890476d2f35738d839024663add4d40c1394fcfcf8499595d9c56524763','Invalid 4K transport, check Git LFS')
        restored=zlib.decompress(payload)
        require(g.sha(restored)==pins[rel],'4K integrity')
        with g.check(P/rel).open('xb')as f:f.write(restored)
        require(g.sha(g.read(P/rel))==pins[rel],'4K readback')
    for k,h in pins.items():
        b=g.read(P/k)
        require(not b.startswith(b'version https://git-lfs.github.com/spec/'),'Git LFS content missing: '+k)
        if not dev:require(g.sha(b)==h,'Input differs: '+k)
    for line in g.read(P/'.gitattributes').decode().splitlines():
        if 'filter=lfs' in line:
            k=line.split()[0].lstrip('/')
            with g.check(P/k).open('rb')as f:
                require(not f.read(80).startswith(b'version https://git-lfs.github.com/spec/'),'Run git lfs pull: '+k)
    return r

def main():
    cli=argparse.ArgumentParser()
    cli.add_argument('action',choices=['doctor','dev','ci','release'])
    cli.add_argument('--id')
    args=cli.parse_args()
    dev=args.action=='dev'
    r=preflight(dev)
    tag='v'+r['version']+'-private.1'
    if args.action=='doctor':
        print('PASS',tag,'MDL',platform.python_version(),'Lupa',lupa.__version__)
        return
    ident=args.id
    require(ident and re.fullmatch('[A-Za-z][A-Za-z0-9_-]{0,48}',ident),'Supply a fresh --id')
    build=g.W/'builds'/ident
    require(not g.check(build).exists(),'Build ID exists')
    publish=args.action=='release'
    if publish:
        head=clean(tag)
        target=g.W/'releases'/tag/ident
        require(not g.check(target).exists(),'Release directory exists')
    subprocess.run([sys.executable,'-I','-B','-X','utf8',str(P/'main.py'),'all','--id',ident]
                   +(['--development'] if dev else []),cwd=P,check=True)
    reports=list(build.glob('all-*.json'))
    require(len(reports)==1,'Missing or ambiguous test report')
    report=json.loads(g.read(reports[0]))
    offline=report['offline']
    require(report['exact_required']==(not dev) and report['version']==r['version']
            and len(offline['events'])==96 and offline['motion']['exact'] and offline['bitmapAudit']['exact'],
            'Replay matrix incomplete')
    require({p['lang'] for p in report['packages']}=={'en','zh-CN'} and len(report['packages'])==2,'Language coverage')
    if not publish:
        print('PASS',args.action,ident)
        return
    require(clean(tag)==head,'Commit changed during build')
    g.BUILD=ident
    g.TOOL=dict(name='pipeline.py',source_sha256=g.sha(g.read(P/'pipeline.py')),command_or_action='release')
    sums=[]
    for item in report['packages']:
        lang=item['lang']
        name=f"MW2019-2023-Kill-Feedback-v{r['version']}-{lang}.zip"
        b=g.read(build/name)
        h=g.sha(b)
        require(item['exact'] and h==r['packages'][lang]==item['zip']['sha256'],'Unverified ZIP')
        g.save(target/name,b,'copy',g.info(build/name,b),note='Verified local staging')
        sums.append(f'{h}  {name}\n')
    g.save(target/'SHA256SUMS.txt',''.join(sums).encode())
    g.save(target/'release.json',g.encode(dict(tag=tag,commit=head,loader='MDL',build=ident,
        sha256=r['packages'],tests=len(offline['events']),game_verified=False,
        report_sha256=g.sha(g.read(reports[0])))))
    print('PASS local release',target)

if __name__=='__main__':main()
