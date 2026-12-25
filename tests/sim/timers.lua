local P, M = T.P, T.P.manager

T.test("a timer counts down and finishes", function()
    local id = T.timer({ spellName = "Smash", duration = 10 })
    T.eq(M.getEventState(id), M.STATES.Active, "state")
    T.step(4)
    T.ok(math.abs(M.getEventRemainingTime(id) - 5.9) < 0.2, "time left")
    T.step(7)
    T.eq(M.getEventInfo(id), nil, "removed after its end")
end)

T.test("pausing holds the time left", function()
    local id = T.timer({ duration = 10 })
    M.pauseEvent(id)
    local left = M.getEventRemainingTime(id)
    T.step(3)
    T.eq(M.getEventState(id), M.STATES.Paused, "state")
    T.eq(M.getEventRemainingTime(id), left, "time left")
    M.resumeEvent(id)
    T.eq(M.getEventState(id), M.STATES.Active, "state after resuming")
    T.step(1)
    T.ok(math.abs(left - 1 - M.getEventRemainingTime(id)) < 0.1, "counts on from there")
    T.reset()
end)

T.test("a timer with broken values doesn't stop the others", function()
    local errors, handler = 0, geterrorhandler()
    seterrorhandler(function() errors = errors + 1 end)
    local success, message = pcall(function()
        local broken = T.timer({ countdownChanges = 5 })
        local id = T.timer({ duration = 2 })
        T.eq(M.getEventInfo(broken), nil, "broken timer")
        T.ok(M.getEventInfo(id), "the other")
        T.step(3)
        T.eq(M.getEventInfo(id), nil, "the other after its end")
    end)
    seterrorhandler(handler)
    if not success then error(message, 0) end
    T.eq(errors, 1, "errors reported")
    T.reset()
end)

T.test("the same source ID replaces its timer", function()
    local first = T.timer({ sourceID = "a" })
    local second = T.timer({ sourceID = "a" })
    T.eq(M.getEventInfo(first), nil, "first")
    T.eq(M.getEventIDFromSource(M.SOURCES.Addon, "a"), second, "second is found")
    T.reset()
end)

T.test("queues after its duration", function()
    local id = T.timer({ duration = 3, maxQueueDuration = 5 })
    T.step(4)
    T.eq(M.getEventState(id), M.STATES.Queued, "state")
    T.eq(M.getEventRemainingTime(id), 0, "time left")
    T.step(5)
    T.eq(M.getEventInfo(id), nil, "removed after its queue")
end)

T.test("removes the timers of one source", function()
    local dbm = T.timer({ source = M.SOURCES.DBM })
    local own = T.timer()
    M.removeAllEvents(M.SOURCES.DBM)
    T.eq(M.getEventInfo(dbm), nil, "DBM's timer")
    T.ok(M.getEventInfo(own), "own timer")
    M.removeAllEvents()
    T.eq(M.hasEvents(), false, "timers left")
end)

T.test("hidden timers aren't displayed", function()
    local id = T.timer()
    T.eq(M.hasVisibleEvents(), true, "visible")
    M.setEventHidden(id, true)
    T.step(0.2)
    T.eq(M.hasVisibleEvents(), false, "visible while hidden")
    M.setEventHidden(id, false)
    T.step(0.2)
    T.eq(M.hasVisibleEvents(), true, "visible again")
    T.reset()
end)

---@return number
local cluster = function(times, merge)
    local widgets = {}
    for i, time in ipairs(times) do widgets[i] = { frame = { positionRemaining = time, eventInfo = { id = i } } } end
    return M.clusterTimers(widgets, {}, { merge_timers = merge, merge_window = 0.2 })
end

T.test("merges timers that end together", function()
    T.eq(cluster({ 5, 5.1, 9 }, true), 2, "groups")
    T.eq(cluster({ 5, 5.1, 9 }, false), 3, "groups without merging")
    T.eq(cluster({ 5, 5.3 }, true), 2, "groups past the merge window")
    -- measured from the first timer, not from the one before
    T.eq(cluster({ 5, 5.15, 5.3 }, true), 2, "groups of a chain")
    local many = {}
    for i = 1, P.MAX_MERGED_TIMER_ICONS + 1 do many[i] = 5 end
    T.eq(cluster(many, true), 2, "groups past the most icons of one")
end)

T.test("a group shows no more icons than its limit", function()
    local settings = P.db.profile.waiting_group
    local waiting = P.TimelineGroups[P.TIMELINE_ZONES.WAITING]
    local before = settings.limit
    local shown = function()
        local count = 0
        for _, item in ipairs(waiting.items) do
            if item.frame:IsShown() then count = count + 1 end
        end
        return count
    end
    settings.limit = 2
    for i = 1, 4 do T.timer({ duration = 300 + 20 * i }) end
    T.step(0.5)
    T.eq(shown(), 2, "icons")
    settings.limit = 0
    P.refreshTimelineGroups()
    T.step(0.5)
    T.eq(shown(), 4, "icons without a limit")
    settings.limit = before
    T.reset()
end)

T.test("timers of Blizzard's timeline that run before the addon loads", function()
    local id = C_EncounterTimeline.AddScriptEvent({ spellID = 1254530, iconFileID = 136025, duration = 20, overrideName = "Smash" })
    T.step(5)
    -- as after a reload, the timeline has the timer and the addon doesn't
    wipe(T.upvalue(P.loadEncounterTimelineEvents, "timelineEvents"))
    M.removeAllEvents()
    T.addon:PLAYER_ENTERING_WORLD("PLAYER_ENTERING_WORLD", false, true)
    T.step(0.2)
    local eventID = M.getEventIDFromSource(M.SOURCES.EncounterTimeline, id)
    T.ok(eventID, "timer")
    T.ok(math.abs(M.getEventRemainingTime(eventID) - 14.8) < 0.3, "time left")
    P.loadEncounterTimelineEvents()
    T.eq(#M.getEventList(), 1, "timers after loading them again")
    C_EncounterTimeline.CancelScriptEvent(id)
    T.reset()
end)

T.test("encounters start and end", function()
    A_Admin.FireEvent("ENCOUNTER_START", 3176, "Boss", 16, 20)
    T.step(0.1)
    T.eq(P.activeEncounterID, 3176, "encounter")
    A_Admin.FireEvent("ENCOUNTER_END", 3176, "Boss", 16, 20, 1)
    T.step(0.1)
    T.eq(P.activeEncounterID, nil, "encounter after its end")
    T.reset()
end)

T.finish()
