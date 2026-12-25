"""Verify frame arbitration and simulated MDL handle updates in packed Lua."""
API = """mix_event=function(kind,i)
 local core=M.caption_runtime.cores[M.caption_runtime.active]
 local c=M.effective_config
 if kind=='hit' then core.hit(M.state,{local_player=true,hits=1},c,false,false)
 elseif kind=='armor' then core.armor_break(M.state,c)
 else core.kill(M.state,{type='8FF0A839830A7692',mission='test',entity_id=800000+i,local_killer=true,bf4_headshot=kind=='head'},c) end
end,
"""


def check(n, rt, a):
    t = n.t
    rt.execute(b"""
    local audio=MDL3.audio
    local play=audio.play
    mix={id=0,vol={},halted={}}
    audio.play=function(ns,key,opt)
      if mix.fail then return false end
      assert(play(ns,key,opt))
      mix.id=mix.id+1;mix.vol[mix.id]=opt.volume;return mix.id
    end
    audio.set=function(id,opt)mix.vol[id]=opt.volume;return true end
    audio.halt=function(id)mix.halted[id]=true;return true end
    """)
    def step(ms):
        t.call(a, 'advance_dt', ms, .001)

    def keys():
        return [v['key'] for v in n.sounds(a)]

    serial = 0
    def send(*events):
        nonlocal serial
        for event in events:
            serial += 1
            t.call(a, 'mix_event', event.encode(), serial)
        step(1)

    for events, expected in [
        (['kill']*6, '11'), (['hit']*6, '20'),
        (['kill','armor'], '17'), (['armor','kill'], '17'),
        (['head','kill'], '16'), (['kill','head'], '16')
    ]:
        n.fresh(a)
        send(*events)
        step(459)
        assert keys() == [expected], (events,keys())
        if len(events)==6 and expected=='11':
            assert n.probe(a)['xp']==420
    n.fresh(a)
    send('kill')
    step(9)
    send('armor')
    step(118)
    send('armor')
    assert keys()==['11','17'], keys()
    send('head')
    send('kill')
    assert keys()==['11','17','16'], keys()
    n.fresh(a)
    send('hit')
    mix = rt.globals().mix
    first = mix.id
    base = mix.vol[first]
    step(43)
    send('hit')
    assert keys()==['20']
    send('hit','kill')
    assert keys()==['20','11','20'],keys()
    hit = mix.id
    step(5)
    floor = 10**(-15/20)
    assert abs(mix.vol[hit]/base-floor)<1e-6, mix.vol[hit]
    assert not mix.halted[first]
    step(4)
    assert mix.halted[first]
    step(40)
    send('hit')
    assert abs(n.sounds(a)[-1]['volume']/base-floor)<1e-6
    step(48)
    send('kill')
    step(80)
    assert floor<mix.vol[mix.id]/base<1
    step(80)
    assert abs(mix.vol[mix.id]/base-1)<1e-6
    n.fresh(a)
    send('kill')
    prev = mix.id
    step(119)
    send('head')
    step(24)
    assert not mix.halted[prev]
    step(2)
    assert mix.halted[prev]
    n.fresh(a)
    mix.fail = True
    send('kill')
    mix.fail = False
    step(20)
    assert not keys()
    send('head')
    assert keys()==['16']
    n.checked(rt)
    return 'ok'
