"""Regression for lethal face deltas and independent sound selections."""
COMMANDERS = ('F79CD8BB654397DF', 'D522FD4748D443A5')
LIGHT = ('10081ACEF6163EF6', '4E97FB073BDC7A4B', 'A35207C6F2150806',
         'B2A6FA1E4284C7E6', 'EACEE39FA017B495', 'BE39E313A1E46BB9',
         '32541FC4EC7C9CDC', '728421351D440EBC', 'A1F37BF2A40FBDE4')


def check(n, rt, a):
    t = n.t

    def step(count):
        t.call(a, 'advance_dt', count, .01)

    def option(key, value):
        t.call(a, 'option', key.encode(), value)
        step(3)

    def keys():
        return [event['key'] for event in n.sounds(a) if event['role'] in ('kill', 'construction')]

    rows = []
    for h in COMMANDERS + LIGHT:
        for mode in ('missing', 'duplicate', 'early', 'late', 'partial', 'peer', 'mute', 'zone'):
            before = n.fresh(a)
            option('headshot_sound_pack', 7 if mode == 'mute' else 3)
            eid = 60000 + len(rows)
            after = int(mode == 'partial')
            zone = dict(hash=2790694386, index=0, before=100, after=after, max=100,
                        damage=100-after, destroyed=not after)
            ev = n.entity(h, eid, zones=[zone], damage=10, health=100)
            if mode == 'peer':
                ev.update(local_attacker=False, attacker_peer='other')
            if mode == 'zone':
                ev['damage'] = 0
            n.fire(rt, a, 'entity_zone_damaged' if mode == 'zone' else 'entity_damaged', ev)
            if mode == 'duplicate':
                n.fire(rt, a, 'entity_zone_damaged', dict(ev, damage=0))
            step(20)
            expected = int(mode not in ('partial', 'peer'))
            xp = expected * (125 if h in COMMANDERS else 75)
            tags = (['KINGSLAYER'] if h in COMMANDERS else []) + ['HEADSHOT']
            s = n.probe(a)
            assert s['xp'] == xp and s['kills']-before == expected, (h, mode, s['xp'])
            assert sorted(n.tags(a)) == sorted(tags * expected), (h, mode, n.tags(a))
            assert s['chain']['total'] == expected, (h, mode)
            if mode in ('early', 'late', 'duplicate'):
                step(130)
                if mode == 'early':
                    n.stat(a)
                    step(38)
                death = n.entity(h, eid, observed='dead_state', local_killer=True,
                                 killer_peer='local-peer', killer_entity=10)
                for name in ('entity_died', 'entity_killed'):
                    n.fire(rt, a, name, death)
                if mode == 'late':
                    step(38)
                if mode != 'early':
                    n.stat(a)
                step(75)
                s = n.probe(a)
                assert (s['xp'], s['kills']-before, s['chain']['total']) == (xp, 1, 1), (h, mode)
            assert keys() == (['16'] if expected and mode != 'mute' else []), (h, mode, keys())
            rows.append([h, mode, xp, keys()])

    option('construction_sound', True)
    option('construction_volume', 60)
    for key, preview, choices in (
        ('headshot_sound_pack', 'medium_headshot', [(7, []), (3, ['16'])]),
        ('heavy_headshot_sound_pack', 'heavy_headshot', [(4, []), (2, ['15'])]),
        ('construction_sound_choice', 'construction', [(1, ['12']), (3, []), (2, ['24'])]),
    ):
        for choice, expected_keys in choices:
            n.fresh(a)
            option(key, choice)
            t.call(a, 'preview', preview.encode())
            step(50)
            assert keys() == expected_keys, (key, choice, keys())
            t.call(a, 'preview', b'stop')
    n.checked(rt)
    return rows


API183 = """art183=function()local k=M.killchains;local b=k.pending or k.batches[1];return b and b.icons[1].art end,
"""


def weak183(n, rt, a):
    t = n.t
    old = rt.globals().HD2Data.zones
    rows = []
    t.call(a, 'option', b'heavy_headshot_sound_pack', 2)
    t.call(a, 'advance_dt', 5, .01)
    for h, zone in [('1A7FCDFF98C664B0', 2354409673), ('965EAE5A51ACDD4A', 2948928094)]:
        for mode in ('first', 'same', 'late', 'duplicate', 'zone', 'partial', 'peer', 'missing',
                     'wrong', 'healthy', 'cached', 'timeout', 'full', 'live', 'foreign'):
            before = n.fresh(a)
            eid = 86000 + len(rows)
            data = dict(hash=zone if mode != 'wrong' else 123, health=int(mode == 'healthy'),
                        max=100, destroyed=mode != 'healthy')
            rt.execute(b"""
                local id,mode,z=...
                local calls=0
                HD2Data.zones=function(i)
                  assert(i==id)
                  calls=calls+1
                  if mode=='full' then return nil,'limit' end
                  if mode=='cached' or (calls>=3 and mode~='timeout' and mode~='foreign') then return {z} end
                end
            """, eid, mode.encode(), rt.table_from({k.encode(): v for k, v in data.items()}))
            if mode in ('zone', 'partial', 'live', 'foreign'):
                after = 0 if mode == 'zone' else 50
                z = dict(hash=zone, index=1, before=100, after=after, max=100,
                         damage=100-after, destroyed=not after)
                ev = n.entity(h, eid, zones=[z], damage=100-after, health=after,
                              attacker_peer='remote' if mode == 'foreign' else 'local-peer')
                n.fire(rt, a, 'entity_zone_damaged', ev)
                assert n.probe(a)['marks'] == int(mode != 'foreign'), (mode, h)
            if mode != 'live':
                death = n.dead(rt, a, h, eid, mode not in ('late', 'same', 'missing', 'peer'),
                               killer_peer='remote' if mode == 'peer' else 'local-peer')
                if mode == 'duplicate':
                    n.fire(rt, a, 'entity_killed', death)
                if mode in ('late', 'same'):
                    if mode == 'late':
                        t.call(a, 'advance_dt', 4, .01)
                    n.stat(a)
            t.call(a, 'advance_dt', 65, .01)
            s = n.probe(a)
            head = mode in ('first', 'same', 'late', 'duplicate', 'zone', 'partial')
            kill = mode not in ('peer', 'missing', 'live')
            art = t.call(a, 'art183')
            keys = [v['key'] for v in n.sounds(a) if v['role'] == 'kill']
            assert s['kills']-before == s['chain']['total'] == int(kill), (mode, h, s['xp'])
            assert s['xp'] == 200*kill + 100*head and ('HEADSHOT' in n.tags(a)) == head, (mode, h, n.tags(a), s['xp'])
            assert art == (b'heavy' if head else b'heavy_skull' if kill else None), (mode, art)
            assert (keys == ['15'] if head else '15' not in keys and bool(keys) == kill), (mode, keys)
            rows.append([h, mode, s['xp'], art.decode() if art else None, keys])
    rt.globals().HD2Data.zones = old
    n.checked(rt)
    return rows


def impaler184(n, rt, a):
    t = n.t
    old = rt.globals().HD2Data.zones
    rows = []
    for mode in ('direct', 'zone', 'snapshot', 'late', 'mirror', 'reverse', 'healthy',
                 'wrong', 'peer', 'corpse', 'timeout', 'tentacle', 'live', 'other', 'cached'):
        before = n.fresh(a)
        h = '672F7DA17F3BA34A' if mode == 'tentacle' else 'DCF8E74212FBEE3B'
        rt.execute(b"""
            local mode=...
            local calls=0
            HD2Data.zones=function(id)
                if id~=951 then return nil,'unavailable' end
                calls=calls+1
                if mode=='cached' or (calls>=3 and mode~='timeout' and mode~='late') then
                    return {{index=0,hash=mode=='wrong' and 2948928094 or 2354409673,
                             health=mode=='healthy' and 1250 or 0,max=1250,destroyed=mode~='healthy'}}
                end
            end
        """, mode.encode())
        z = dict(hash=2354409673, index=0, before=1250, after=0, max=1250, damage=1250, destroyed=True)
        ev = n.entity(h, 951, zones=[z], damage=1250, health=0)
        if mode in ('direct', 'zone', 'live'):
            n.fire(rt, a, 'entity_zone_damaged' if mode == 'zone' else 'entity_damaged', ev)
        death = n.entity(h, 951, local_killer=True, killer_peer='other' if mode == 'peer' else 'local-peer',
                         observed='corpse' if mode == 'corpse' else 'dead_state', position=dict(x=40, y=0, z=0))
        if mode == 'other':
            n.stat(a)
        if mode == 'reverse':
            n.fire(rt, a, 'entity_killed', death)
        if mode != 'live':
            n.fire(rt, a, 'entity_died', death)
        if mode == 'mirror':
            n.fire(rt, a, 'entity_killed', death)
        if mode == 'late':
            t.call(a, 'advance_dt', 1, .01)
            n.fire(rt, a, 'entity_damaged', ev)
        t.call(a, 'advance_dt', 15 if mode == 'other' else 65, .01)
        s = n.probe(a)
        head = mode in ('direct', 'zone', 'snapshot', 'late', 'mirror', 'reverse', 'other')
        kill = mode not in ('peer', 'tentacle', 'live')
        art = t.call(a, 'art183')
        keys = [v['key'] for v in n.sounds(a) if v['role'] == 'kill']
        assert s['kills']-before == s['chain']['total'] == int(kill), (mode, s['xp'])
        assert s['xp'] == 200*kill + 100*head and ('HEADSHOT' in n.tags(a)) == head, (mode, s['xp'])
        assert art == (b'heavy' if head else b'heavy_skull' if kill else None), (mode, art)
        assert (keys == ['15'] if head else '15' not in keys and bool(keys) == kill), (mode, keys)
        if mode == 'other':
            n.dead(rt, a, '1A7FCDFF98C664B0', 952, False)
            t.call(a, 'advance_dt', 10, .01)
            assert n.probe(a)['chain']['total'] == 2
        rows.append([mode, s['xp'], art.decode() if art else None, keys])
    rt.globals().HD2Data.zones = old
    n.checked(rt)
    return rows


def heavy184(n, rt, a):
    t = n.t
    old = rt.globals().HD2Data.zones
    rows = []
    targets = [
        ('1A7FCDFF98C664B0', 2354409673),
        ('6B202392F4AB605E', 2354409673),
        ('3AFF5FD7D5450B99', 2354409673),
        ('A05BD1EC67B3AC4C', 2354409673),
        ('9E2E17F2CCCCAFDD', 2354409673),
        ('960B48A421A3FAAA', 2354409673),
        ('0AB7B92B131C228C', 2354409673),
        ('EF04CB84D097A497', 2354409673),
        ('EF570293245A17C2', 2948928094),
        ('1E66EE1F6F7FD00E', 2354409673),
        ('3E0537D606438FEA', 2354409673),
        ('96BA14C9EBB49CE1', 2354409673),
        ('D37E8D120D2836E3', 3823307762),
        ('30F2DEE2333F227A', 3823307762),
        ('1897BDD32105D2DC', 2354409673),
        ('6DAB2EADF5D8B692', 2354409673),
        ('E44EC9F9B3FE1D2A', 2354409673),
        ('32CDEADA234FB8DF', 2354409673),
        ('965EAE5A51ACDD4A', 2948928094),
        ('D63FCBFF0851B7AF', 2948928094),
        ('137988CEA16458F7', 2354409673),
        ('BC242702FB46B7E7', 2354409673),
    ]
    for h, zone in targets:
        vox = h == 'BC242702FB46B7E7'
        factory = zone == 3823307762
        for mode in ('direct', 'zone', 'body', 'snapshot', 'late', 'wrong', 'partial', 'peer'):
            before = n.fresh(a)
            rt.execute(b"""
                local m,h=...
                local calls=0
                HD2Data.zones=function(id)
                    calls=calls+1
                    if m=='snapshot' and calls>=2 then return {{hash=h,health=0,max=100,destroyed=true}} end
                    if m=='wrong' and calls>=2 then return {{hash=123,health=0,max=100,destroyed=true}} end
                end
            """, mode.encode(), zone)
            after = 50 if mode == 'partial' or vox else 0
            z = dict(hash=zone, index=24 if vox else 0, before=100, after=after, max=100,
                     damage=100-after, destroyed=not after)
            ev = n.entity(h, 951, zones=[z], damage=100-after, health=after,
                          attacker_peer='other' if mode == 'peer' else 'local-peer')
            if mode in ('direct', 'zone', 'partial', 'peer'):
                n.fire(rt, a, 'entity_damaged' if mode == 'direct' else 'entity_zone_damaged', ev)
            n.dead(rt, a, h, 951)
            if mode == 'late':
                t.call(a, 'advance_dt', 1, .01)
                n.fire(rt, a, 'entity_damaged', ev)
            t.call(a, 'advance_dt', 65, .01)
            s = n.probe(a)
            head = (mode in ('direct', 'zone') or (mode == 'partial' and not factory)
                    or (mode in ('snapshot', 'late') and not vox))
            art = t.call(a, 'art183')
            keys = [v['key'] for v in n.sounds(a) if v['role'] == 'kill']
            xp = (150 if h == '960B48A421A3FAAA' else 200) + 100*head
            assert s['kills']-before == s['chain']['total'] == 1, (h, mode, s['xp'])
            assert s['xp'] == xp and ('HEADSHOT' in n.tags(a)) == head, (h, mode, s['xp'], xp)
            assert art == (b'heavy' if head else b'heavy_skull'), (h, mode, art)
            assert (keys == ['15'] if head else '15' not in keys and bool(keys)), (h, mode, keys)
            rows.append([h, mode, s['xp'], art.decode(), keys])
    rt.globals().HD2Data.zones = old
    n.checked(rt)
    return rows
