"""Replay the package under fresh Lua VMs. No original dev tree required."""
import importlib,itertools,json,sys,gc
from guard import read,check,sha,encode

def run(root,package):
    tests=root/'tests'
    for file in tests.iterdir():check(file)
    sys.path.insert(0,str(tests))
    import support,events as n,capture
    support.package=package
    import decap171,mix173,wz174,check176
    capture.EXTRA=decap171.API183+check176.API+mix173.API+capture.EXTRA
    t=n.t
    result={'hub':'0.7.0 offline fixture','events':[]}
    for lang,profile,vm,style in itertools.product(('en','zh-CN'),('COD20','Original'),('luajit','lua51'),(1,2)):
        rt,a=n.create(lang,profile,vm,style)
        def step(i):t.call(a,'advance_dt',i,.01)
        def chain():return t.obj(t.call(a,'chain_stats'))['total']
        for mode in ('normal','teammate','duplicate','late','missing','early'):
            before=n.fresh(a)
            h='1A7FCDFF98C664B0'
            if mode=='early':n.stat(a);step(38)
            if mode=='teammate':
                n.dead(rt,a,h,711,False,local_killer=False,killer_peer='other')
            else:n.dead(rt,a,h,711,mode in ('normal','duplicate'))
            if mode=='late':step(38);n.stat(a)
            if mode=='duplicate':n.dead(rt,a,h,711,False)
            step(72);s=n.probe(a)
            expected=int(mode not in ('teammate','missing'))
            obs=[s['kills']-before,s['xp'],len(n.sounds(a)),chain(),len(s['tags'])]
            assert obs==[expected,200*expected,3*expected,expected,2*expected],(lang,profile,vm,style,mode,obs)
            if expected:assert sorted(int(v['key']) for v in n.sounds(a)) in ([40,43,49],[40,45,49])
            result['events'].append([lang,profile,vm,style,mode,obs])
        n.fresh(a)
        if profile=='COD20':hits=t.obj(t.call(a,'state106'))['hit']['hits']
        t.call(a,'proof_hit',b'heavy');step(5)
        assert len(n.sounds(a))==1
        if profile=='COD20':assert t.obj(t.call(a,'state106'))['hit']['hits']==hits+1
        n.checked(rt)
        result.setdefault('check176', []).append([lang,profile,vm,style,check176.check(n,rt,a,style)])
        result.setdefault('mix173', []).append([lang,profile,vm,style,mix173.check(n,rt,a)])
        result.setdefault('wz174', []).append([lang,profile,vm,style,wz174.check(n,rt,a)])
        result.setdefault('decap171', []).append([lang,profile,vm,style,decap171.check(n,rt,a)])
        result.setdefault('weak183', []).append([lang,profile,vm,style,decap171.weak183(n,rt,a)])
        result.setdefault('armor185', []).append([lang,profile,vm,style,decap171.armor185(n,rt,a,profile)])
        result.setdefault('impaler184', []).append([lang,profile,vm,style,decap171.impaler184(n,rt,a)])
        result.setdefault('heavy184', []).append([lang,profile,vm,style,decap171.heavy184(n,rt,a)])
        result.setdefault('cadence184', []).append([lang,profile,vm,style,mix173.cadence184(n,rt,a,profile)])
        # Replay the full menu sequence using the packed, shared preview table.
        n.fresh(a)
        t.call(a,'preview',b'markers')
        step(1100)
        clips=[int(v['key']) for v in n.sounds(a) if int(v['key'])>=1000]
        assert clips==[1020,1020,1020,1011,1016,1011,1016,1017,1015],(lang,profile,vm,style,clips)
        result.setdefault('compact182',[]).append([lang,profile,vm,style,clips])
        t.call(a,'preview',b'stop')
        step(2)
        n.checked(rt)
        print('event matrix',lang,profile,vm,style,flush=True)
        del rt,a
        gc.collect()
    for name in ('motion','bitmapAudit'):
        # Reset monkey-patched capture helpers between the two upstream fixtures.
        importlib.reload(capture)
        importlib.reload(n)
        mod=importlib.import_module(name+'170')
        expected=json.loads(read(tests/(name+'.json')))
        observed=json.loads(encode(mod.rows))
        assert len(observed)==len(expected)==12
        for index,(x,y) in enumerate(zip(observed,expected)):
            assert x==y,(name,index,'does not match reference')
        result[name]=dict(rows=len(observed),exact=True,sha256=sha(encode(observed)))
    return result
