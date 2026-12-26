"""Replay the WZ1-only routing after mix173 has installed simulated audio handles."""


def check(n, rt, a):
    t = n.t
    mix = rt.globals().mix

    def step(ms):
        t.call(a, 'advance_dt', 1, ms/1000)

    def option(name, value):
        t.call(a, 'option', name.encode(), value)
        step(20)

    def keys():
        return [int(v['key']) for v in n.sounds(a)]

    def click(key, ms=50):
        t.call(a, 'preview', key.encode())
        step(0)
        step(ms)

    def head(i, ms):
        t.call(a, 'mix_event', b'head', i)
        step(ms)

    option('headshot_sound_pack', 1)
    option('heavy_headshot_sound_pack', 1)
    n.fresh(a)
    ids = []
    for i in range(16):
        head(i, 50)
        ids.append(mix.id)
        if i >= 3:
            assert mix.halted[ids[i-3]]
        assert all(not mix.halted[j] for j in ids[-3:])
        if i == 7:
            assert n.probe(a)['xp'] == 720
    step(150)
    sounds = keys()
    accents = [k for k in sounds if k in (43,45)]
    assert sounds.count(40) == sounds.count(49) == 6 and len(accents) == 16, sounds
    assert set(accents)=={43,45}
    assert all(x != y for x, y in zip(accents, accents[1:]))
    n.fresh(a)
    head(50, 1)
    head(51, 44)
    assert sum(k in (43,45) for k in keys()) == 1
    head(52, 1)
    assert sum(k in (43,45) for k in keys()) == 2
    head(52, 80)
    step(80)
    step(400)
    assert len(keys()) == 4
    n.fresh(a)
    for i in range(6):
        t.call(a, 'mix_event', b'head', 100+i)
    step(10)
    step(150)
    step(400)
    assert len(keys()) == 3
    n.fresh(a)
    mix.fail = True
    head(300, 1)
    step(150)
    mix.fail = False
    step(500)
    assert not keys()
    n.fresh(a)
    for key in ('headshot','medium_headshot','heavy_headshot'):
        click(key)
    step(150)
    assert 40 in keys() and 49 in keys() and len(keys()) == len(set(keys())) == 5, keys()
    click('stop')
    # Deterministic independent offsets for both delay extremes.
    rt.execute(b'''
    original_random=math.random
    offsets={149,0,60,100,100,110,110,120}
    math.random=function(lo,hi)
      if hi==149 then assert(lo==0);return table.remove(offsets,1)end
      return original_random(lo)
    end
    ''')
    n.fresh(a)
    head(500,1)
    assert 49 in keys() and 40 not in keys()
    step(148)
    assert 40 not in keys()
    step(1)
    assert keys().count(40)==1
    n.fresh(a)
    click('heavy_headshot',1)
    assert len(keys())==1
    step(60)
    assert keys()[-1]==40 and 49 not in keys()
    step(40)
    assert keys()[-1]==49
    click('stop')
    n.fresh(a)
    click('headshot',1)
    click('stop',1)
    step(120)
    assert len(keys())==1
    n.fresh(a)
    head(501,1)
    option('kill_sound',False)
    step(130)
    assert len(keys())==1
    option('kill_sound',True)
    rt.execute(b'assert(#offsets==0);math.random=original_random')

    click('stop')
    for key,field,choices in (
        ('headshot','headshot_sound_pack',[(2,15),(3,16),(4,11),(5,12),(6,13),(7,None)]),
        ('heavy_headshot','heavy_headshot_sound_pack',[(2,15),(3,16),(4,None)]),
        ('heavy','heavy_sound_pack',[(1,None),(3,15),(4,16)]),
    ):
        for choice,expected in choices:
            n.fresh(a)
            option(field, choice)
            click(key)
            assert keys() == ([] if expected is None else [expected]), (key,choice,keys())
            click('stop')
    n.fresh(a)
    option('headshot_sound_pack',1)
    option('kill_sound',False)
    head(400, 50)
    assert not keys()
    option('kill_sound',True)
    option('heavy_sound_pack',2)
    option('heavy_headshot_sound_pack',1)
    option('kill_volume',50)
    for preview in (False,True):
        for event,pool in [('heavy',{43,45}),('heavy_headshot',{51,52})]:
            draws=[]
            n.fresh(a)
            for i in range(12):
                before=len(keys())
                first=mix.id
                if preview:
                    click(event,1)
                    step(150)
                else:
                    t.call(a,'mix_event',event.encode(),900+i)
                    step(1)
                    step(150)
                group=keys()[before:]
                assert len(group)==3 and 40 in group and 49 in group,(preview,event,i,group)
                draw=next(x for x in group if x not in (40,49))
                assert draw in pool,(event,draw)
                expected=70 if event=='heavy_headshot' else 50
                assert abs(mix.vol[first+group.index(draw)+1]-expected)<1e-5,(preview,event,draw)
                draws.append(draw)
            assert all(x!=y for x,y in zip(draws,draws[1:])),draws
            # Previous previews can leave the bag partway through a round.
            size=len(pool)
            assert any(all(set(draws[j:j+size])==pool for j in range(offset,13-size,size))
                       for offset in range(size)),draws
            click('stop')
    n.fresh(a)
    click('heavy',20)
    click('heavy_headshot',25)
    click('heavy_headshot',20)
    step(150)
    assert sorted(k for k in keys() if k in (40,49))==[40,49],keys()
    assert len([k for k in keys() if k in (43,45)])==1 and len([k for k in keys() if k in (51,52)])==1,keys()
    click('stop')
    n.fresh(a)
    for event in ('headshot','medium_headshot','heavy','medium_headshot','heavy','headshot'):
        click(event,50)
    step(150)
    shared=[v for v in keys() if v not in (40,49)]
    assert len(shared)==6 and set(shared)=={43,45} and all(x!=y for x,y in zip(shared,shared[1:])),shared
    click('stop')
    # Check volume at submission, including callbacks delayed by the alert scheduler.
    for level in (25,50,100):
        option('kill_volume',level)
        for event in ('headshot','medium_headshot','heavy','heavy_headshot'):
            n.fresh(a)
            start=mix.id
            click(event,1)
            step(150)
            assert sorted(k for k in keys() if k in (40,49))==[40,49] and len(keys())==3,keys()
            for j,k in enumerate(keys(),1):
                expected=min(level,65.84154299433823)*(1.2 if k==40 else 1.4 if k in (51,52) else 1)
                assert abs(mix.vol[start+j]-expected)<1e-5,(event,level,k,mix.vol[start+j])
            click('stop')
    option('kill_volume',50)
    option('headshot_sound_pack',3)
    option('heavy_headshot_sound_pack',2)
    n.fresh(a)
    n.checked(rt)
    return dict(bodies=6, lfe=6, accents=16, unique_per_round=2,heavy_draws=48,level_checks=12)
