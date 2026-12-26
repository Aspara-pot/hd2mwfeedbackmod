"""Verify frame arbitration and simulated MDL handle updates in packed Lua."""
API = """dotstream=function(frames,hz,direct)
 local hs=M.hit_style and M.hit_style.state[M.hit_style.active] or M.hit_state
 local visual,sound,accepted={},{},{}
 local function sample(i)
  local v=hs.metrics.hits or 0
  local count=#audio_events
  local acceptedBefore=M.hit_validation.damage_feedback
  local id=99000+(i%12)
  h.fire('entity_damaged',{entity_id=id,enemy=true,local_attacker=true,attacker_peer='local-peer',health=100,damage=10,type='8FF0A839830A7692',semantic_id='enemy/v1/terminids/scavenger_base',mission=epoch})
  if direct then h.fire('player_hit',{local_player=true,hits=1,mission=epoch})end
  update(1/hz)
  if M.hit_validation.damage_feedback>acceptedBefore then accepted[#accepted+1]=i end
  if (hs.metrics.hits or 0)>v then visual[#visual+1]=i end
  for j=count+1,#audio_events do if audio_events[j].role=='dot'then sound[#sound+1]=i end end
 end
 for i=1,frames do sample(i)end
 return {accepted=accepted,visual=visual,sound=sound}
end,
mix_event=function(kind,i)
 local core=M.caption_runtime.cores[M.caption_runtime.active]
 local c=M.effective_config
 if kind=='hit' or kind=='dot' then core.hit(M.state,{local_player=true,hits=1},c,kind=='dot',false)
 elseif kind=='armor' then core.armor_break(M.state,c)
 else core.kill(M.state,{type=(kind=='heavy' or kind=='heavy_headshot') and '1A7FCDFF98C664B0' or '8FF0A839830A7692',mission='test',entity_id=800000+i,local_killer=true,bf4_headshot=kind=='head' or kind=='heavy_headshot'},c) end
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
    n.fresh(a)
    t.call(a,'option',b'dot_volume',50)
    step(20)
    send('dot')
    dot = mix.id
    send('hit')
    assert keys()==['23'], keys()
    send('kill')
    step(6)
    assert abs(mix.vol[dot]/50-floor)<1e-6
    step(36)
    send('hit','dot')
    send('dot')
    assert keys()==['23','11','20'],keys()
    step(10)
    assert mix.halted[dot]
    for key,value in [('construction_sound',True),('construction_volume',60),('construction_sound_choice',1)]:
        t.call(a,'option',key.encode(),value)
    step(30)

    def click(key, ms=16):
        t.call(a,'preview',key.encode())
        # The menu dispatches the callback at frame end. Tick again for playback.
        t.call(a,'advance_dt',1,0)
        t.call(a,'advance_dt',1,ms/1000)

    def stop():
        click('stop')
        n.fresh(a)

    stop()
    for key in ('standard','medium','heavy','headshot','medium_headshot','heavy_headshot','construction','turret'):
        click(key)
    step(170)
    assert keys() in (['11','43','12'],['11','45','12']),keys()
    stop()
    for _ in range(6):
        click('construction')
    step(170)
    assert keys()==['12'],keys()
    stop()
    click('standard')
    click('armor')
    click('construction')
    click('medium_headshot',104)
    click('turret',16)
    assert keys()==['11','17','12','16','12'],keys()
    stop()
    click('hit')
    current = mix.id
    normal = mix.vol[current]
    click('turret')
    step(6)
    assert abs(mix.vol[current]/normal-floor)<1e-6
    click('construction',113)
    assert keys()==['20','12']
    click('construction',1)
    assert keys()==['20','12','12']
    step(10)
    assert abs(mix.vol[current]/normal-floor)<1e-6
    stop()
    mix.fail=True
    click('construction')
    mix.fail=False
    step(200)
    assert keys()==[]
    click('construction')
    click('stop')
    step(200)
    assert keys()==['12']
    n.fresh(a)
    n.checked(rt)
    return 'ok'


def cadence184(n, rt, a, profile):
    t = n.t
    rows = []
    for hz in (60, 140):
        for direct in (False, True):
            n.fresh(a)
            stream = t.obj(t.call(a, 'dotstream', hz*3, hz, direct))
            visual, sound = n.seq(stream['visual']), n.seq(stream['sound'])
            keys = [v['key'] for v in n.sounds(a)]
            if direct:
                assert not sound and len(keys) == 60 and '23' not in keys, (hz, keys)
            else:
                assert visual == (sound if profile == 'COD20' else [])
                assert n.seq(stream['accepted']) == sound and len(sound) == 14 and keys == ['23']*14, (hz, visual, sound, keys)
                assert all(b-a == (13 if hz == 60 else 30) for a, b in zip(sound, sound[1:]))
            rows.append([hz, direct, len(visual), len(keys), sound])
    n.fresh(a)
    n.checked(rt)
    return rows
