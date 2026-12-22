local debug,xpcall=DEBUG,XPCALL
-- MDL mod options (2.0): the Mod Options Menu API, provided by MDL.
--
-- Mod Options Menu (CowboyBingus) installs itself only while the global
-- `ModOptionsMenu` does not exist yet. MDL starts before every other addon,
-- so when it sets the global first, MOM steps aside on its own and the mods
-- written for MOM register with MDL instead. Their options are shown on each
-- mod's page in MDL, with no row limit and no ESC tab of their own.
--
-- The public behaviour follows MOM's documented API (api 1, version 3):
--   register_option(id, spec) -> true | false, reason
--     spec: type 'toggle' | 'choice' | 'slider', label, mod, mod_id,
--           description, default, choices, min, max, step, gap.
--           Texts may be functions returning the text in the current language.
--     Registering the same id again with the same definition returns true;
--     a different definition is refused.
--   get(id)        -> value (toggle: boolean, choice: 1-based index, slider: number)
--   set(id, value) -> true | false, reason   (does not call on_change)
--   on_change(id, fn(value, id))              (called when the player changes it)
--   ready()        -> true
-- Values are kept in the same file MOM uses (ModOptionsMenu.values: one
-- "id<TAB>value" line per option, sorted), so switching between MOM and MDL
-- keeps every setting.
local O = {}

O.VALUES_FILE = 'ModOptionsMenu.values'
O.SAVE_DELAY = 1.0
O.LIMITS = {label = 64, mod = 40, choice = 48, description = 400, id = 96, mod_id = 64}

-- Characters of a UTF-8 string (continuation bytes not counted).
local function chars(text)
    local _, extra = text:gsub('[\128-\191]', '')
    return #text - extra
end
O.chars = chars

-- A text given as a string or a function returning one. limit: characters;
-- empty = allow the empty string.
function O.resolve(value, limit, empty)
    if type(value) == 'function' then
        local ok, text = pcall(value)
        value = ok and text or nil
    end
    if type(value) == 'number' then value = tostring(value) end
    if type(value) ~= 'string' then return nil end
    if value == '' and not empty then return nil end
    if limit and chars(value) > limit then return nil end
    return value
end

-- 'mods/<author>/<name>' of the addon whose code is calling (MDL's own chunks
-- skipped). Live mods run from MDL have chunk names like
-- '@arsenal:<uuid>/mods/<author>/<name>', launch addons '@mods/...'.
-- Returns owner (or nil) and the raw source.
function O.caller(own_sources, first_level)
    for level = first_level or 3, 40 do
        local info = debug.getinfo(level, 'S')
        if not info then break end
        local source = info.source
        if info.what ~= 'C' and source and not own_sources[source] then
            return source:match('(mods/[%w_]+/[%w_]+)'), source
        end
    end
    return nil, nil
end

local function decimals_of(min, step)
    local decimals = 0
    while decimals < 3 and math.abs(step * 10 ^ decimals - math.floor(step * 10 ^ decimals + 0.5)) > 1e-6 do
        decimals = decimals + 1
    end
    if decimals == 0 and min % 1 ~= 0 then decimals = 1 end
    return decimals
end

function O.snap(option, value)
    if type(value) ~= 'number' or not (value > -math.huge and value < math.huge) then return nil end
    local steps = math.floor((value - option.min) / option.step + 0.5)
    local snapped = math.min(option.max, math.max(option.min, option.min + steps * option.step))
    return tonumber(string.format('%.' .. option.decimals .. 'f', snapped))
end

function O.valid(option, value)
    if option.kind == 'toggle' then return type(value) == 'boolean' end
    if type(value) ~= 'number' or value ~= value then return false end
    if option.kind == 'choice' then return value % 1 == 0 and value >= 1 and value <= #option.choices end
    return value >= option.min and value <= option.max
end

function O.encode(option, value)
    if option.kind == 'toggle' then return value and 'true' or 'false' end
    if option.kind == 'choice' then return tostring(value) end
    return string.format('%.6g', value)
end

function O.decode(option, text)
    if option.kind == 'toggle' then
        if text == 'true' then return true elseif text == 'false' then return false end
        return nil
    end
    local value = tonumber(text)
    if value == nil then return nil end
    if option.kind == 'slider' then value = O.snap(option, value) end
    return O.valid(option, value) and value or nil
end

-- id -> text of a values file, or nil when it holds none.
function O.parse_values(text)
    if type(text) ~= 'string' then return nil end
    local values, found = {}, false
    for id, value in text:gmatch('([^\t\r\n]+)\t([^\r\n]*)') do values[id], found = value, true end
    return found and values or nil
end

function O.values_text(values)
    local lines = {}
    for id, text in pairs(values) do lines[#lines + 1] = id .. '\t' .. text end
    table.sort(lines)
    return table.concat(lines, '\n') .. '\n'
end

-- The option a spec describes, or nil and the reason.
local function build(id, spec)
    local L = O.LIMITS
    if type(id) ~= 'string' or id == '' or #id > L.id or id:find('%c') or type(spec) ~= 'table' then
        return nil, 'invalid option registration'
    end
    local label = O.resolve(spec.label, L.label)
    if not label then return nil, 'invalid option registration' end
    if spec.mod ~= nil and not O.resolve(spec.mod, L.mod) then return nil, 'invalid mod name' end
    if spec.mod_id ~= nil and not (type(spec.mod_id) == 'string' and #spec.mod_id <= L.mod_id
        and spec.mod_id:find('^[%w_%.%-/:]+$')) then
        return nil, 'invalid mod_id'
    end
    local option = {id = id, kind = spec.type, label = label, gap = spec.gap == true,
        sources = {label = spec.label, description = spec.description, choices = {}, mod = spec.mod}}
    if spec.description ~= nil then
        option.description = O.resolve(spec.description, L.description, true)
        if not option.description then return nil, 'invalid description' end
    end
    if option.kind == 'toggle' then
        if spec.default ~= nil and type(spec.default) ~= 'boolean' then return nil, 'invalid default' end
        option.default = spec.default == true
    elseif option.kind == 'choice' then
        local choices = spec.choices
        if type(choices) ~= 'table' or #choices < 2 or #choices > 16 then
            return nil, 'choices must list 2 to 16 names'
        end
        option.choices = {}
        for index, choice in ipairs(choices) do
            local text = O.resolve(choice, L.choice)
            if not text then return nil, 'invalid choice name' end
            option.choices[index] = text
            option.sources.choices[index] = choice
        end
        option.default = spec.default == nil and 1 or spec.default
    elseif option.kind == 'slider' then
        local min, max, step = spec.min, spec.max, spec.step or 1
        if type(min) ~= 'number' or type(max) ~= 'number' or type(step) ~= 'number'
            or not (min < max) or not (step > 0) or step > max - min
            or not (min > -math.huge and max < math.huge) then
            return nil, 'slider needs min < max and 0 < step <= max - min'
        end
        option.min, option.max, option.step, option.decimals = min, max, step, decimals_of(min, step)
        option.default = spec.default == nil and min or spec.default
        if type(option.default) == 'number' then option.default = O.snap(option, option.default) end
    else
        return nil, 'type must be toggle, choice or slider'
    end
    if not O.valid(option, option.default) then return nil, 'invalid default' end
    return option
end
O.build = build

-- Texts given as functions may differ between registrations (another
-- language); only texts given as strings are compared.
local function same(a, b)
    local function same_text(x, y, sx, sy) return type(sx) == 'function' or type(sy) == 'function' or x == y end
    local sa, sb = a.sources, b.sources
    if a.kind ~= b.kind or a.default ~= b.default or not same_text(a.label, b.label, sa.label, sb.label)
        or not same_text(a.description, b.description, sa.description, sb.description) then
        return false
    end
    if a.kind == 'choice' then
        if #a.choices ~= #b.choices then return false end
        for i = 1, #a.choices do
            if not same_text(a.choices[i], b.choices[i], sa.choices[i], sb.choices[i]) then return false end
        end
    elseif a.kind == 'slider' then
        return a.min == b.min and a.max == b.max and a.step == b.step
    end
    return true
end

-- options = {path = values file path or nil, read = fn(path) -> text,
--            write = fn(path, text) -> ok, log = fn(line), own_sources = {source = true}}
function O.new(options)
    options = options or {}
    local own = options.own_sources or {}
    local self = {revision = 0, options = {}, values = {}, callbacks = {}, groups = {}, order = {}}
    local saved, dirty, timer, written = nil, false, 0, nil
    local function log(line) if options.log then pcall(options.log, 'mod options: ' .. line) end end

    local function saved_values()
        if saved then return saved end
        saved = {}
        local path = options.path
        if path and options.read then
            local text = options.read(path)
            local values = O.parse_values(text)
            if values then
                if O.values_text(values) == text then written = text end
            else
                values = O.parse_values(options.read(path .. '.bak'))
                if values then log('values read from the backup file') end
            end
            saved = values or saved
        end
        return saved
    end
    self.saved_values = saved_values

    function self.flush()
        if not dirty then return true end
        dirty = false
        local merged = {}
        for id, text in pairs(saved_values()) do merged[id] = text end
        for id, option in pairs(self.options) do merged[id] = O.encode(option, self.values[id]) end
        local text = O.values_text(merged)
        if text == written then return true end
        if not (options.path and options.write) then return false end
        local ok = options.write(options.path, text)
        if ok then written = text else dirty, timer = true, 5; log('cannot save ' .. tostring(options.path)) end
        return ok
    end
    function self.step(dt)
        if not dirty then return end
        timer = timer - (type(dt) == 'number' and dt or 0)
        if timer <= 0 then self.flush() end
    end
    local function changed_value(option, value)
        saved_values()[option.id] = O.encode(option, value)
        dirty, timer = true, O.SAVE_DELAY
        self.revision = self.revision + 1
    end

    -- The group (one per mod) an option belongs to: by mod_id, else by the
    -- registering addon and the mod name, else by the mod name.
    local function group_for(spec, owner, source)
        local title = O.resolve(spec.mod, O.LIMITS.mod)
        local key
        if spec.mod_id then key = 'id:' .. spec.mod_id
        elseif owner then key = 'owner:' .. owner .. '\0' .. tostring(title and title:upper() or '')
        else key = 'name:' .. tostring(title and title:upper() or source or '?') end
        local group = self.groups[key]
        if not group then
            local fallback = owner and (owner:match('([%w_]+)$') or owner):gsub('_', ' ') or 'Mod'
            group = {key = key, title = title or fallback, title_source = spec.mod, owner = owner, mod_id = spec.mod_id,
                source = source, order = {}, sequence = #self.order + 1}
            self.groups[key] = group
            self.order[#self.order + 1] = group
        end
        return group
    end

    local api = {api = 1, version = 3, max_mods = 512, max_options = 1024, provider = 'MDL'}
    function api.register_option(id, spec)
        local option, reason = build(id, spec)
        if not option then return false, reason end
        local existing = self.options[id]
        if existing then
            if same(existing, option) then return true end
            return false, 'option already registered differently'
        end
        local owner, source = O.caller(own)
        -- A tail call (`return ModOptionsMenu.register_option(...)`) hides the
        -- mod's chunk; the mod MDL is running at the moment stands in.
        if not owner and options.fallback_owner then owner = options.fallback_owner() end
        local group = group_for(spec, owner, source)
        option.group = group
        group.order[#group.order + 1] = option
        self.options[id] = option
        local text = saved_values()[id]
        local value = text and O.decode(option, text)
        if value == nil then value = option.default end
        self.values[id] = value
        self.revision = self.revision + 1
        log('registered ' .. id .. ' (' .. option.kind .. ') for ' .. tostring(group.title)
            .. (owner and (' [' .. owner .. ']') or ''))
        return true
    end
    function api.get(id) return self.values[id] end
    function api.set(id, value)
        local option = self.options[id]
        if not option then return false, 'unknown option' end
        if option.kind == 'slider' and type(value) == 'number' then value = O.snap(option, value) end
        if not O.valid(option, value) then return false, 'invalid value' end
        if self.values[id] ~= value then
            self.values[id] = value
            changed_value(option, value)
        end
        return true
    end
    function api.on_change(id, callback)
        if type(id) ~= 'string' or type(callback) ~= 'function' then return false, 'invalid callback' end
        local list = self.callbacks[id] or {}
        list[#list + 1] = callback
        self.callbacks[id] = list
        return true
    end
    function api.ready() return true end
    self.api = api

    -- The player changed an option in MDL: applied at once, saved, and the
    -- mod's on_change callbacks run (each in pcall; a failing one is logged).
    function self.change(id, value)
        local option = self.options[id]
        if not option then return false, 'unknown option' end
        if option.kind == 'slider' and type(value) == 'number' then value = O.snap(option, value) end
        if not O.valid(option, value) then return false, 'invalid value' end
        if self.values[id] == value then return true end
        self.values[id] = value
        changed_value(option, value)
        for _, callback in ipairs(self.callbacks[id] or {}) do
            local ok, problem = pcall(callback, value, id)
            if not ok then log('on_change for ' .. id .. ' failed: ' .. tostring(problem)) end
        end
        return true
    end
    function self.reset(id)
        local option = self.options[id]
        if option then return self.change(id, option.default) end
        return false
    end
    -- Current texts (they may follow the language).
    function self.label(option) return O.resolve(option.sources.label, nil) or option.label end
    function self.description(option)
        if option.sources.description == nil then return nil end
        return O.resolve(option.sources.description, nil, true) or option.description
    end
    function self.choice(option, index)
        local source = option.sources.choices[index]
        return source ~= nil and O.resolve(source, nil) or option.choices[index]
    end
    function self.title(group) return O.resolve(group.title_source, nil) or group.title end

    -- Groups that belong to a mod: its addon name (mods/author/name), or a
    -- group whose mod_id or title matches one of the given names.
    function self.groups_for(addon, names)
        local found = {}
        local wanted = {}
        for _, name in ipairs(names or {}) do if type(name) == 'string' then wanted[name:upper()] = true end end
        -- Groups registered without a known owner (e.g. through a tail call)
        -- join the mod's own group of the same name.
        for _, group in ipairs(self.order) do
            if addon and (group.owner == addon or group.mod_id == addon) then
                local title = self.title(group)
                if title then wanted[title:upper()] = true end
            end
        end
        for _, group in ipairs(self.order) do
            local mine = addon and (group.owner == addon or group.mod_id == addon)
            if not mine and not group.owner then
                local title = self.title(group)
                mine = (title and wanted[title:upper()]) or (group.mod_id and wanted[group.mod_id:upper()])
            end
            if mine and #group.order > 0 then found[#found + 1] = group end
        end
        return found
    end
    function self.count() local n = 0 for _ in pairs(self.options) do n = n + 1 end return n end
    return self
end

return O
