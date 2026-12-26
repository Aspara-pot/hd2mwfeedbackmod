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


API183 = """armor185=function()if not M.hit_style then return {} end;local s=M.hit_style.state[M.hit_style.active];return {cross=s.marker and s.marker.tint,icon=s.icon and s.icon.group,breaks=s.metrics.armor_breaks or 0}end,
art183=function()local k=M.killchains;local b=k.pending or k.batches[1];return b and b.icons[1].art end,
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


def armor185(n, rt, a, profile):
    t = n.t
    plates = {
        'EF570293245A17C2': [(2, 3132428787, 150), (3, 3219989280, 150)],
        'E8F19A0AA958E46D': [(6, 1718849480, 100), (8, 910168392, 100), (10, 2285536861, 100), (12, 1292409874, 100), (14, 2521122466, 100), (16, 2287997415, 100), (18, 1213493290, 100), (20, 2654732204, 100), (22, 542570689, 150), (24, 2821435435, 200)],
        '905809A4C28D8A45': [(0, 3359845876, 300)],
        '1A7FCDFF98C664B0': [(5, 3645316777, 800), (6, 642837133, 800), (7, 1550611350, 800), (8, 311157436, 800), (9, 3649436600, 800), (10, 3901216619, 800)],
        '6B202392F4AB605E': [(5, 3645316777, 800), (6, 642837133, 800), (7, 1550611350, 800), (8, 311157436, 800), (9, 3649436600, 800), (10, 3901216619, 800)],
        '3AFF5FD7D5450B99': [(5, 3645316777, 1000), (6, 642837133, 1000), (7, 1550611350, 1000), (8, 311157436, 1000), (9, 3649436600, 1000), (10, 3901216619, 1000)],
        '0AB7B92B131C228C': [(5, 3645316777, 800), (6, 642837133, 800), (7, 1550611350, 800), (8, 311157436, 800), (9, 3649436600, 800), (10, 3901216619, 800), (11, 3479875018, 800), (12, 2940298578, 800)],
        'A05BD1EC67B3AC4C': [(5, 3645316777, 1000), (6, 642837133, 1000), (7, 1550611350, 1000), (8, 311157436, 1000), (9, 3649436600, 1000), (10, 3901216619, 1000)],
        '960B48A421A3FAAA': [(0, 2788309256, 1000), (1, 677146428, 1000), (2, 1835607290, 1000), (4, 1407126525, 1000), (5, 3684288920, 1000), (6, 955870979, 1000), (8, 3238730028, 1000), (9, 1740200548, 1000), (10, 3598446782, 1000), (12, 3399406593, 1000), (13, 3442687536, 1000), (14, 1456971760, 1000), (17, 2385491650, 1500), (18, 2196473125, 1500)],
        '20B9C7734DAEAD65': [(4, 555344623, 400), (5, 1396685506, 400)],
        '453FE22C634EB30F': [(4, 555344623, 400), (5, 1396685506, 400), (10, 2731752840, 200), (12, 4148128503, 200), (15, 2508312486, 200), (17, 1233155712, 200), (22, 3684440353, 200), (23, 3125654219, 200), (26, 3407867444, 200), (27, 3587805462, 200), (30, 3858539604, 200), (31, 2536471439, 200)],
        'D465D9C7F77A07CB': [(2, 2163760507, 15000), (3, 2445314871, 15000), (4, 1158152972, 15000), (5, 1514912418, 15000), (6, 1490585339, 15000), (7, 539385235, 15000), (9, 1747222272, 15000), (10, 1400675795, 15000), (11, 2962192068, 15000), (12, 1123363385, 15000), (13, 3923484977, 15000), (14, 2319925780, 15000)],
        'DA40BB347C7447F2': [(6, 1718849480, 100), (8, 910168392, 100), (10, 2285536861, 100), (12, 1292409874, 100), (14, 2521122466, 100), (16, 2287997415, 100), (18, 1213493290, 100), (20, 2654732204, 100), (22, 542570689, 150), (24, 2821435435, 200)],
        '08E6FFC2474287BD': [(6, 1718849480, 100), (8, 910168392, 100), (10, 2285536861, 100), (12, 1292409874, 100), (14, 2521122466, 100), (16, 2287997415, 100), (18, 1213493290, 100), (20, 2654732204, 100), (22, 542570689, 150), (24, 2821435435, 200)],
        'DCF8E74212FBEE3B': [(3, 3649436600, 1000), (5, 3901216619, 1000), (7, 1550611350, 1000), (8, 311157436, 1000), (11, 755679288, 1000), (12, 3381574742, 1000), (13, 1656873753, 1000), (14, 1137817384, 1000)],
        '604A794EC45BB820': [(6, 1718849480, 100), (8, 910168392, 100), (10, 2285536861, 100), (12, 1292409874, 100), (14, 2521122466, 100), (16, 2287997415, 100), (18, 1213493290, 100), (20, 2654732204, 100), (22, 542570689, 150), (24, 2821435435, 200)],
        'D37E8D120D2836E3': [(0, 3855409172, 1500), (2, 3397250344, 1500), (4, 1107268593, 1500), (6, 3537040019, 1500), (8, 3605070158, 1500), (10, 2134717446, 1500), (12, 1427854374, 1500), (14, 2056349619, 1500), (16, 3704032724, 1500), (18, 795062091, 1500), (20, 1014263934, 2200), (21, 1267542692, 2200), (22, 749543552, 2200), (23, 3717870980, 2200), (27, 1131732613, 2200)],
        '30F2DEE2333F227A': [(0, 3855409172, 1500), (2, 3397250344, 1500), (4, 1107268593, 1500), (6, 3537040019, 1500), (8, 3605070158, 1500), (10, 2134717446, 1500), (12, 1427854374, 1500), (14, 2056349619, 1500), (16, 3704032724, 1500), (18, 795062091, 1500), (20, 1014263934, 2200), (21, 1267542692, 2200), (22, 749543552, 2200), (23, 3717870980, 2200), (27, 1131732613, 2200)],
        '9E2E17F2CCCCAFDD': [(0, 2788309256, 1000), (1, 677146428, 1000), (2, 1835607290, 1000), (4, 1407126525, 1000), (5, 3684288920, 1000), (6, 955870979, 1000), (8, 3238730028, 1000), (9, 1740200548, 1000), (10, 3598446782, 1000), (12, 3399406593, 1000), (13, 3442687536, 1000), (14, 1456971760, 1000), (17, 2385491650, 1500), (18, 2196473125, 1500)],
        'EF04CB84D097A497': [(0, 2788309256, 1000), (1, 677146428, 1000), (2, 1835607290, 1000), (4, 1407126525, 1000), (5, 3684288920, 1000), (6, 955870979, 1000), (8, 3238730028, 1000), (9, 1740200548, 1000), (10, 3598446782, 1000), (12, 3399406593, 1000), (13, 3442687536, 1000), (14, 1456971760, 1000), (17, 2385491650, 1500), (18, 2196473125, 1500)],
    }
    # Keep the excluded Illuminate zones as negative controls.
    excluded = {'E8F19A0AA958E46D', '905809A4C28D8A45', 'DA40BB347C7447F2',
                '08E6FFC2474287BD', '604A794EC45BB820'}
    cases = [(h, i, v, m, 'excluded' if h in excluded else 'plate')
             for h, zones in plates.items() for i, v, m in zones]
    for h in ('DCF8E74212FBEE3B', '1A7FCDFF98C664B0'):
        for mode in ('rapid', 'mirror', 'reverse', 'body0', 'missing', 'wrong', 'peer',
                     'partial', 'flesh', 'duplicate', 'identity', 'overflow', 'invalid', 'anonymous'):
            cases.append((h, 3 if h[0]=='D' else 9, 3649436600, 1000 if h[0]=='D' else 800, mode))
    for i, v in ((3, 4040905747), (4, 1543954086)):
        cases.append(('A1F37BF2A40FBDE4', i, v, 125, 'guard'))
    for h, zones in plates.items():
        if (14, 2521122466, 100) in zones:
            cases.append((h, 15, 2521122466, 100, 'exposed'))
    for h, i, v, m, mode in cases:
        before = n.fresh(a)
        zone = dict(index=i, hash=v, max=m, before=m, after=0, damage=m, destroyed=True)
        ev = n.entity(h, 951, zones=[zone], health=1200, max_health=3000)
        if mode in ('missing', 'wrong', 'anonymous'):
            del zone['hash']
            zone.update(name='zone_'+str(i), max=3000)
            if mode=='wrong':
                zone['hash'] = 2354409673
            if mode=='anonymous':
                del zone['name']
        if mode=='peer':
            ev['attacker_peer'] = 'other'
        if mode=='partial':
            zone.update(after=10, damage=m-10, destroyed=False)
        if mode=='invalid':
            zone['damage'] = m+1
        if mode=='flesh':
            zone.update(index=4 if h[0]=='D' else 13, hash=1081134001)
        if mode=='identity':
            ev['semantic_id'] = 'enemy/v1/terminids/other'
        if mode=='body0':
            ev['damage'] = 0
        if mode in ('mirror', 'reverse'):
            ev['damage'] = 20
        if mode=='mirror':
            n.fire(rt, a, 'entity_damaged', ev)
        n.fire(rt, a, 'entity_damaged' if mode=='body0' else 'entity_zone_damaged', ev)
        if mode=='reverse':
            n.fire(rt, a, 'entity_damaged', ev)
        if mode in ('rapid', 'overflow'):
            t.call(a, 'advance_dt', 1, .01)
            for target in ([951] if mode=='rapid' else range(980, 1000)):
                n.fire(rt, a, 'entity_damaged', n.entity(h, target, damage=5, health=1195))
        t.call(a, 'advance_dt', 8, .01)
        visual = t.obj(t.call(a, 'armor185'))
        if mode=='duplicate':
            t.call(a, 'advance_dt', 10, .01)
            n.fire(rt, a, 'entity_zone_damaged', ev)
            t.call(a, 'advance_dt', 8, .01)
        broken = mode not in ('excluded', 'guard', 'exposed', 'wrong', 'peer', 'partial', 'flesh', 'identity', 'invalid', 'anonymous')
        keys = [v['key'] for v in n.sounds(a)]
        assert keys.count('17') == int(broken), (h, i, mode, keys)
        if profile=='COD20':
            assert visual['breaks']==int(broken), (h, i, mode, visual)
            if broken:
                assert visual.get('icon')=='broken' and visual.get('cross')=='blue', (h, i, mode, visual)
        state = n.probe(a)
        assert state['kills']==before and state['chain']['total']==0 and state['xp']==25*(mode=='flesh'), (h, i, mode)
        if mode=='guard':
            assert [v['role'] for v in n.sounds(a)] == ['hit']
            n.dead(rt, a, h, 951)
            t.call(a, 'advance_dt', 60, .01)
            assert n.probe(a)['xp']==50 and n.probe(a)['kills']==before+1
            assert [v['role'] for v in n.sounds(a)] == ['hit', 'kill']
    for h in ('F96257FCAE258CAA', 'FEB484EE972469F7'):
        for mode in ('death', 'corpse', 'mirror', 'reverse', 'partial', 'zone', 'zero', 'foreign',
                     'self', 'missing', 'mismatch', 'repeat', 'arm', 'nonlocal', 'wrong_zone'):
            before = n.fresh(a)
            ev = n.entity(h, 952, local_killer=mode!='nonlocal', killer_self=mode=='self',
                          observed='corpse' if mode=='corpse' else 'dead_state',
                          killer_peer='other' if mode=='foreign' else 'local-peer')
            if mode=='missing':
                del ev['killer_peer']
            if mode=='mismatch':
                ev['semantic_id'] = 'enemy/v1/automatons/other'
            if mode=='arm':
                arm = dict(index=7, hash=361496362, before=260, after=0, damage=260, max=260, destroyed=True)
                n.fire(rt, a, 'entity_zone_damaged', n.entity('B92435FBF60F0748', 952, health=500, zones=[arm]))
            elif mode in ('partial', 'zero', 'zone', 'repeat', 'wrong_zone'):
                ev.update(health=0 if mode=='zero' else 300, damage=500)
                if mode in ('zone', 'repeat', 'wrong_zone'):
                    ev['zones'] = [dict(index=0, hash=123 if mode=='wrong_zone' else 691778481,
                                        before=800, after=0, damage=800, max=800, destroyed=True)]
                    n.fire(rt, a, 'entity_zone_damaged', ev)
                else:
                    n.fire(rt, a, 'entity_damaged', ev)
                if mode=='repeat':
                    t.call(a, 'advance_dt', 22, .01)
                    n.fire(rt, a, 'entity_died', ev)
            else:
                if mode=='reverse':
                    n.fire(rt, a, 'entity_killed', ev)
                n.fire(rt, a, 'entity_died', ev)
                if mode=='mirror':
                    n.fire(rt, a, 'entity_killed', ev)
            t.call(a, 'advance_dt', 9, .01)
            expected = mode in ('death', 'corpse', 'mirror', 'reverse', 'zone', 'zero', 'repeat')
            keys = [v['key'] for v in n.sounds(a)]
            if mode=='arm':
                assert '17' not in keys
            else:
                assert keys == (['17'] if expected else []), (h, mode, keys)
            if profile=='COD20':
                visual = t.obj(t.call(a, 'armor185'))
                assert visual['breaks']==int(expected), (h, mode, visual)
                if expected and mode!='repeat':
                    assert visual.get('icon')=='broken' and visual.get('cross')=='blue'
            state = n.probe(a)
            assert state['kills']==before and state['chain']['total']==state['xp']==0
            cases.append((h, mode))
    n.checked(rt)
    return len(cases)
