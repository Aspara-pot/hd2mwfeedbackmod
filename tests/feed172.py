"""Exercise the feed in the same VM as actual credit handling and the MDL canvas mock."""
API = """outside172=function(outside)
 if outside then
  h.real_mission=h.mission
  h.mission=function()local m=h.real_mission();m.in_mission=false;return m end
 else h.mission=h.real_mission;h.real_mission=nil end
end,
feed_status=function()
 return {rows=M.feed.rows,error=M.feed.error,drawing=fixture_feed_frame or {}}
end,
"""


def check(n, rt, a, lang):
    t = n.t
    alpha = 'F79CD8BB654397DF'
    rifle = '968211C0033DCE64'
    eagle = '2EA01CB1676ACA29'
    laser = 'EC3575E7A93793BB'

    def step(frames):
        t.call(a, 'advance_dt', frames, .01)

    def snapshot():
        frame = t.obj(t.call(a, 'feed_status'))
        assert 'error' not in frame, frame
        return n.seq(frame['rows']), n.seq(frame['drawing'])

    def check_gap(draw, expected):
        # Match the native measure stub in replay.lua, including truncated labels.
        counts = []
        names = {}
        for v in draw:
            text = v.get('text', '')
            if not text:
                continue
            assert not text.startswith(('×', '?')), text
            if text.startswith('x') and text[1:].isdigit():
                name = names[v['y']]
                width = len(name['text'].encode()) * name['size'] * .45
                gap = v['x'] - name['x'] - width
                assert abs(gap - 8 * name['size'] / 19) < .001 and v['align'] == 'left', v
                counts.append(text)
            else:
                names[v['y']] = v
        assert counts == expected, counts

    def attr(i, h, source, confidence='held', local=True):
        kind = 'weapon' if confidence == 'held' else confidence
        n.fire(rt, a, 'kill_attributed', dict(local_killer=local, enemy=True,
               killer_peer='local-peer' if local else 'other', victim_id=i, victim_type=h,
               means=dict(kind=kind, type=source, confidence=confidence)))

    def option(key, value):
        t.call(a, 'option', key.encode(), value)
        step(4)

    n.fresh(a)
    option('personal_feed', True)
    option('feed_inferred', True)
    attr(100, alpha, rifle)
    n.dead(rt, a, alpha, 100)
    step(25)
    rows, draw = snapshot()
    assert len(rows) == 1 and rows[0]['n'] == 1 and rows[0]['source'] == rifle, rows
    assert any(v.get('icon', '').endswith('/w088') for v in draw)
    assert any(v.get('text') == ('Alpha Commander' if lang == 'en' else '阿尔法指挥官') for v in draw)
    assert not any(v.get('text', '').startswith(('x1', '×', '?')) for v in draw)
    n.stat(a, 1, 2)
    n.dead(rt, a, alpha, 101, False)
    attr(101, alpha, rifle)
    n.dead(rt, a, alpha, 101, False)
    step(8)
    rows, draw = snapshot()
    assert len(rows) == 1 and rows[0]['n'] == 2
    check_gap(draw, ['x2', 'x2'])
    assert any(v.get('text') == 'x2' and v['size'] > 24 for v in draw), draw
    step(22)
    check_gap(snapshot()[1], ['x2'])
    assert [v['size'] for v in snapshot()[1] if v.get('text') == 'x2'] == [21]
    attr(102, alpha, eagle, 'explosion')
    n.stat(a, 1, 3)
    n.dead(rt, a, alpha, 102, False)
    step(20)
    assert [r['source'] for r in snapshot()[0]] == [rifle, eagle]
    attr(103, alpha, laser, local=False)
    n.dead(rt, a, alpha, 103, False, local_killer=False, killer_peer='other')
    step(60)
    assert len(snapshot()[0]) == 2

    n.fresh(a)
    option('feed_inferred', False)
    attr(104, alpha, rifle)
    n.dead(rt, a, alpha, 104)
    step(24)
    assert 'source' not in snapshot()[0][0]
    assert not any('icon' in v for v in snapshot()[1])
    n.stat(a, 1, 2)
    n.dead(rt, a, alpha, 105, False, killer_type=laser)
    step(24)
    assert snapshot()[0][1]['source'] == laser
    n.fresh(a)
    option('feed_inferred', True)
    attr(106, alpha, '0000000000000001')
    n.dead(rt, a, alpha, 106)
    step(24)
    assert 'source' not in snapshot()[0][0]
    n.fresh(a)
    n.stat(a)
    step(75)
    assert not snapshot()[0]
    t.call(a, 'outside172', True)
    step(12)
    before = n.probe(a)['kills']
    t.call(a, 'preview', b'feed')
    step(12)
    assert len(snapshot()[0]) == 1
    step(44)
    assert snapshot()[0][0]['n'] == 16
    step(79)
    rows, draw = snapshot()
    assert [v['n'] for v in rows] == [24, 8, 3, 2, 1, 1]
    assert len([v for v in draw if 'icon' in v]) == 6
    for scale in (100, 60, 150, 100):
        option('feed_scale', scale)
        check_gap(snapshot()[1], ['x24', 'x8', 'x3', 'x2'])
        assert abs(snapshot()[1][0]['size'] - 19 * scale / 100) < .001
    assert len({v['color'][2] for v in draw if 'text' in v and v['size']==19}) >= 3
    t.call(a, 'preview', b'stop')
    step(3)
    assert snapshot() == ([], [])
    t.call(a, 'preview', b'markers')
    step(240)
    assert snapshot()[0] and n.probe(a)['kills'] == before
    t.call(a, 'preview', b'stop')
    step(4)
    assert snapshot() == ([], [])
    t.call(a, 'outside172', False)
    n.fresh(a)
    for i in range(8):
        n.stat(a, 1, i+1)
        n.dead(rt, a, alpha, 200+i, False, killer_type=rifle)
        step(80)
    rows, draw = snapshot()
    assert len(rows) == 1 and rows[0]['n'] == 8
    step(440)
    assert snapshot() == ([], [])
    # Keep the incrementing row visible even when six new sources arrive.
    n.fresh(a)
    for i in range(2):
        n.stat(a, 1, i+1)
        n.dead(rt, a, alpha, 300+i, False, killer_type=rifle)
    step(3)
    for i in range(6):
        n.stat(a, 1, i+3)
        n.dead(rt, a, alpha, 302+i, False)
    step(15)
    rows, _ = snapshot()
    assert len(rows) == 6 and rows[0]['n'] == 2, rows
    n.fresh(a)
    assert not snapshot()[0]
    option('personal_feed', False)
    n.stat(a, 1, 9)
    n.dead(rt, a, alpha, 250, False, killer_type=rifle)
    step(30)
    assert not snapshot()[0]
    option('personal_feed', True)
    n.checked(rt)
    return True
