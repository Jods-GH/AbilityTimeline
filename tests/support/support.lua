-- helpers of the simulator tests, simulator.py puts them in front of every test file
local AceAddon = LibStub and LibStub("AceAddon-3.0", true)
T = { addon = AceAddon and AceAddon:GetAddon("AbilityTimeline", true) }
if not T.addon then error("AT-TESTS addon not loaded") end
A_Admin.SetManualClock(GetTime())
-- the game's limit on an addon's time per second counts real time, in which the simulator is far slower than the game
SetCVar("luaScriptBucketThrottleEnabled", "0")

local passed, failed = 0, 0

---@param run function
---@param wanted string
---@return any
T.upvalue = function(run, wanted)
    for i = 1, 255 do
        local name, value = debug.getupvalue(run, i)
        if not name then return end
        if name == wanted then return value end
    end
end

T.P = T.upvalue(T.addon.SlashCommand, "private")
-- the frames whose OnUpdate creates icons and draws window animations
local drivers = { T.upvalue(T.P.Tween, "driver"), T.upvalue(T.P.manager.addEvent, "ticker") }
-- and the frames enter and exit effects are drawn on, made when the first effects play
local acquireHost = T.upvalue(T.P.ThemeApply.PlayExit, "acquireHost")
-- kept in T, the simulator's garbage collector doesn't see that a function still uses its environment
T.hostMeta = { __index = _G }
T.hostEnvironment = setmetatable({ CreateFrame = function(...)
    local host = CreateFrame(...)
    table.insert(drivers, host)
    return host
end }, T.hostMeta)
setfenv(acquireHost, T.hostEnvironment)

---advances the game's clock, OnUpdate scripts and timers run in it. The simulator stops callbacks that take longer than
---0.2 s, which these updates can, but not the test itself: they run from here instead
---@param seconds number
---@param dt number|nil
T.step = function(seconds, dt)
    dt = dt or 0.05
    for _ = 1, math.max(1, math.floor(seconds / dt + 0.5)) do
        local updates = {}
        for i, driver in ipairs(drivers) do
            updates[i] = driver:GetScript("OnUpdate")
            driver:SetScript("OnUpdate", nil)
        end
        A_Admin.AdvanceTime(dt)
        for i, update in ipairs(updates) do
            drivers[i]:SetScript("OnUpdate", update)
            if drivers[i]:IsVisible() then update(drivers[i], dt) end
        end
    end
end

T.ok = function(value, what)
    if not value then error(what .. ": expected a value, got " .. tostring(value), 2) end
end

T.eq = function(actual, expected, what)
    if actual ~= expected then
        error(("%s: expected %s, got %s"):format(what, tostring(expected), tostring(actual)), 2)
    end
end

---runs a test and goes on after a failure
---@param name string
---@param run function
T.test = function(name, run)
    local start = os.time()
    local success, message = xpcall(run, function(message) return tostring(message) .. "\n" .. debugstack(2) end)
    if success then
        passed = passed + 1
        print(("AT-PASSED %s in %d s"):format(name, os.time() - start))
    else
        failed = failed + 1
        print("AT-FAILED " .. name .. ": " .. message)
    end
end

---adds a timer, by default one of 20 s
---@param info table|nil -- as for manager.addEvent
---@return number eventID
T.timer = function(info)
    info = info or {}
    info.source = info.source or T.P.manager.SOURCES.Addon
    info.duration = info.duration or 20
    local eventID = T.P.manager.addEvent(info)
    T.step(0.1)
    return eventID
end

T.reset = function()
    T.P.manager.removeAllEvents()
    T.P.closeSettings()
    T.step(0.5)
end

---@param widget table -- an AceGUI widget
---@param matches fun(widget: table): boolean
---@return table|nil -- it, or the first of its descendants that matches
T.find = function(widget, matches)
    if matches(widget) then return widget end
    for _, child in ipairs(widget.children or {}) do
        local found = T.find(child, matches)
        if found then return found end
    end
end

---ends a test file, without it the file counts as failed
T.finish = function()
    -- a failed test can leave timers, the simulator would go on with them
    T.P.manager.removeAllEvents()
    print(("AT-TESTS %d passed %d failed"):format(passed, failed))
    if failed > 0 then error("AT-TESTS failed") end
end

-- the tour would open over every test
T.IsTourDue = T.P.IsTourDue
T.P.IsTourDue = function() return false end
