local style, width, height, cap, full_hud, workload, chain_count, no_captions, deny_images = select(7, ...)
local no_cap = no_captions == '1'
local G = sr.Gui
local role_counts = {hit = 0, caption = 0, chain = 0}
local reports, roles, visible, owners = {}, {}, {}, {}
local observe, touched, submitted = false, {}, {}
local screen = {w = width, h = height}
local serial = 0
local function count(key, layer, draw)
    if not observe then return end
    local category = reports[layer]
    category[key] = (category[key] or 0) + 1
    if draw then touched[layer] = true end
end
local function layer_for(z)
    if z >= 970 and z <= 972 then return 'hit' end
    if z >= 700 and z <= 760 then return 'chain' end
    return 'caption'
end
local function note(id, layer, is_visible)
    if visible[id] then role_counts[layer] = role_counts[layer] - 1 end
    visible[id] = is_visible or nil
    if is_visible then
        role_counts[layer] = role_counts[layer] + 1
        submitted[layer] = true
    end
end
local function create(gui, kind, z, c)
    serial = serial + 1
    roles[serial] = true
    owners[serial] = gui
    if observe then
        local layer = layer_for(z)
        roles[serial] = layer
        note(serial, layer, c[1] > 0)
        count(kind .. '_create', layer, true)
    end
    return serial
end
local function revise(kind, id, c)
    if observe then
        local layer = roles[id]
        note(id, layer, c[1] > 0)
        count(kind .. '_update', layer, true)
    end
    return true
end
local function erase(kind, id)
    if observe then
        local layer = roles[id]
        note(id, layer, false)
        count(kind .. '_destroy', layer, true)
    end
    roles[id], owners[id] = nil, nil
    return true
end
function G.rect(gui, p, s, c) return create(gui, 'rect', p[3], c) end
function G.update_rect(_, id, p, s, c) return revise('rect', id, c) end
function G.destroy_rect(_, id) return erase('rect', id) end
function G.bitmap(gui, name, p, s, c) return create(gui, 'bitmap', p[3], c) end
function G.update_bitmap(_, id, name, p, s, c) return revise('bitmap', id, c) end
function G.destroy_bitmap(_, id) return erase('bitmap', id) end
function G.bitmap_uv(gui, name, u, v, p, s, c) return create(gui, 'bitmap', p[3], c) end
function G.update_bitmap_uv(_, id, name, u, v, p, s, c) return revise('bitmap', id, c) end
function G.triangle(gui, a, b, c, z, color) return create(gui, 'triangle', z, color) end
function G.destroy_triangle(_, id) return erase('triangle', id) end
function G.move() count('gui_move', 'chain', true); return true end
function G.resolution() return width, height end
function G.material(_, name) return name end
function sr.Application.can_get(kind) return kind == 'material' or kind == 'texture' end
if deny_images == '1' then
    local original_can_get = sr.Application.can_get
    function sr.Application.can_get(kind, name)
        if kind == 'material' or kind == 'texture' then return false end
        return original_can_get(kind, name)
    end
end
function sr.Material.set_vector4() return true end
function sr.Quaternion.from_elements(...) return {...} end
function sr.World.destroy_gui(_, gui)
    for id, owner in pairs(owners) do
        if owner == gui then
            if observe then note(id, roles[id], false) end
            roles[id], owners[id] = nil, nil
        end
    end
    return true
end

local canvas_visible = 0
local canvas_status = {}
MDL3.audio.api = 2
MDL3.gui = {api = 1, canvas = function(spec)
    if spec.layer == 46 then
        local next_frame = {}
        return {
            screen = function() return {w=1920,h=1080} end,
            begin = function() next_frame = {} end,
            measure = function(_,text,size) return #text*size*.45 end,
            text = function(_,text,x,y,opts)
                next_frame[#next_frame+1]={text=text,x=x,y=y,size=opts.size,color=opts.color,align=opts.align}
            end,
            image = function(_,name,x,y,w,h,opts)
                assert(python_material(name),name)
                next_frame[#next_frame+1]={icon=name,w=w,h=h,x=x,y=y}
            end,
            finish = function() fixture_feed_frame=next_frame end,
            clear = function() fixture_feed_frame={} end,
            destroy = function() fixture_feed_frame={} end,
        }
    end
    assert(spec.units == 'pixels' and spec.layer == 99)
    count('canvas_create', 'hit', false)
    local pending = 0
    return {
        screen = function() return screen end,
        begin = function() pending = 0; count('canvas_begin', 'hit', false) end,
        image = function(_, name, x, y, w, h)
            pending = pending + 1
            count('canvas_image', 'hit', true)
        end,
        finish = function()
            canvas_visible = pending
            if pending > 0 then submitted.hit = true end
            count('canvas_finish', 'hit', false)
        end,
        status = function() return canvas_status end,
        clear = function() canvas_visible = 0; count('canvas_clear', 'hit', true); return true end,
        destroy = function() canvas_visible = 0; count('canvas_destroy', 'hit', true); return true end,
    }
end}

local M = assert(loadstring(source, '@mods/codex/cod20_kill_feedback'))()
local frame, time, epoch = 0, 0, 1
function h.mission() return {in_mission = true, epoch = epoch, now = time} end
function h.fire(name, e)
    e.event, e.mission, e.time, e.frame = name, epoch, time, frame
    h.fixture_certificate(name, e)
    for _, sub in pairs(h.entries) do
        if sub.enabled and sub.event == name then sub.callback(e) end
    end
end
local function update(dt)
    frame, time = frame + 1, time + dt
    _G.update(dt)
    if not M.active or M.stopped then error(tostring(M.status) .. ' / ' .. tostring(M.last_error)) end
end
for i = 1, 40 do update(.05) end
assert(M.menu_ready, tostring(M.status) .. ' ' .. tostring(M.menu_registration and M.menu_registration.reason))
local function option(key, value)
    local id = 'cod20_feedback.' .. key
    assert(opts.options[id] and opts.change(id, value), key)
end
if opts.options['cod20_feedback.hit_effect'] then option('hit_effect', true) end
option('hitmarker_style', style)
option('hitmarker_fps', cap)
option('image_rendering', true)
option('mask_clarity', 75)
option('hit_sound', false)
option('kill_sound', false)
option('construction_sound', false)
option('kill_effect', full_hud and not no_cap)
option('killchains', full_hud)
if full_hud and not no_cap then option('caption_style', style) end
if chain_count ~= nil and chain_count ~= '' then option('killchains_count', tonumber(chain_count)) end
local dt = 1 / 120
for i = 1, 48 do update(dt) end
assert(M.package_hit_feedback and M.effective_config.hit_effect and
    M.hitmarker_style == style and M.effective_config.hitmarker_fps == cap)
assert(M.live_hits_available and M.live_kills_available,
    tostring(M.live_hits_available) .. '/' .. tostring(M.live_kills_available) .. ' ' .. tostring(M.status))

local counts = {}
local next_id = 80000
local semantic_id = 'enemy/v1/terminids/scavenger_base'
local function event(kind)
    if observe then counts[kind] = (counts[kind] or 0) + 1 end
    next_id = next_id + 1
    if kind == 'ordinary' or kind == 'head' or kind == 'dot' then
        h.fire('entity_damaged', {entity_id = next_id, enemy = true, local_attacker = true,
            snapshot_proof = true, health = 55, damage = 10, semantic_id = semantic_id})
        if kind ~= 'dot' then
            h.fire('player_hit', {local_player = true, hits = 1, headshot = kind == 'head'})
        end
    elseif kind == 'kill' or kind == 'head_kill' then
        h.fire('entity_killed', {entity_id = next_id, enemy = true, local_killer = true,
            semantic_id = semantic_id, type = '8FF0A839830A7692',
            position = {x = 40, y = 0, z = 0}, headshot = kind == 'head_kill'})
    elseif kind == 'shield' then
        assert(M.hit_style.factory[style].destroy(M.hit_style.state[style],
            {local_killer = true, mission = epoch, entity_id = next_id}, {part = true}, M.effective_config))
    end
end

local backends, hit_routes, starting_metrics = {}, {}, {}
local function record_frame()
    local status = M.hit_render_status or 'unknown'
    backends[status] = (backends[status] or 0) + 1
    for layer, n in pairs(role_counts) do
        if layer == 'hit' then n = n + canvas_visible end
        local category = reports[layer]
        category.visible_sum = category.visible_sum + n
        category.visible_peak = math.max(category.visible_peak, n)
        if n > 0 then category.visible_frames = category.visible_frames + 1 end
        if touched[layer] then category.changed_frames = category.changed_frames + 1 end
    end
    local r = reports.hit
    local route = ((r.canvas_image or 0) > (hit_routes.last_images or 0) and 'canvas' or '')
    local rects = (r.rect_create or 0) + (r.rect_update or 0)
    if rects > (hit_routes.last_rects or 0) then route = route .. 'rect' end
    if route ~= '' then hit_routes[route] = (hit_routes[route] or 0) + 1 end
    hit_routes.last_images, hit_routes.last_rects = r.canvas_image or 0, rects
end

local function step(i)
    if observe then
        touched.hit, touched.caption, touched.chain = nil, nil, nil
        submitted.hit = nil
    end
    if i % 4 == 1 then
        if workload == 'ordinary' then
            event('ordinary')
        elseif workload == 'mixed' then
            local phase = math.floor(i / 4) % 30
            if phase % 6 == 4 then
                event(phase % 12 == 4 and 'head' or 'dot')
            else
                event('ordinary')
            end
        end
    end
    if workload == 'killstorm' then
        if i % 4 == 1 then event('ordinary') end
        if i % 12 == 3 then event((math.floor(i / 12) % 2 == 0) and 'kill' or 'head_kill') end
        if i % 120 == 96 then for j = 1, 12 do event('kill') end end
    elseif workload == 'spike' then
        if i >= 60 and i <= 119 and i % 2 == 0 then event('kill') end
    elseif workload == 'mixed' then
        if i % 12 == 3 then event(i % 24 == 3 and 'head_kill' or 'kill') end
        if i % 120 == 7 or i % 120 == 66 then event('shield') end
        if full_hud and i % 120 == 96 then for j = 1, 12 do event('kill') end end
    end
    update(dt)
    if observe then record_frame() end
end

local function begin_observation()
    for layer in pairs(role_counts) do
        reports[layer] = {visible_sum = 0, visible_peak = 0, visible_frames = 0, changed_frames = 0}
    end
    backends, hit_routes, starting_metrics, counts = {}, {}, {}, {}
    for key, value in pairs(M.hit_style.state[style].metrics) do
        if type(value) == 'number' then starting_metrics[key] = value end
    end
    starting_metrics.hud_kills = M.state.metrics.kills
    observe = true
end

local function finish_observation()
    observe = false
    hit_routes.last_images, hit_routes.last_rects = nil, nil
    local metrics = {}
    for key, value in pairs(M.hit_style.state[style].metrics) do
        if type(value) == 'number' then metrics[key] = value - (starting_metrics[key] or 0) end
    end
    return {draw = reports, backends = backends, submission_frames = hit_routes,
        events = counts, hit_metrics = metrics, kills = M.state.metrics.kills - starting_metrics.hud_kills}
end

local function warmup(drain)
    if workload == 'spike' then
        -- No events before the measured burst.
        for i = 1, 480 do update(dt) end
    else
        for i = 1, 480 do step(i) end
    end
    if drain then for i = 1, 960 do update(dt) end end
    collectgarbage('collect')
end

local function first_submission(kind)
    observe = true
    for i = 1, 120 do update(dt) end
    assert(role_counts.hit == 0 and canvas_visible == 0, 'marker still visible before event')
    submitted.hit = nil
    event(kind)
    if submitted.hit then return 0 end
    for i = 1, 60 do
        update(dt)
        if submitted.hit then return i end
    end
    return -1
end

local function shutdown()
    observe = false
    _G.shutdown()
    local retained = 0
    for _ in pairs(roles) do retained = retained + 1 end
    assert(next(h.entries) == nil and retained == 0 and canvas_visible == 0,
        'GUI leaked; retained primitives=' .. retained .. ' canvas=' .. canvas_visible)
end

return {step = step, warmup = warmup, begin_observation = begin_observation,
    finish_observation = finish_observation, first_submission = first_submission, shutdown = shutdown}
