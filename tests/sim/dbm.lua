-- the newest DBM, downloaded and loaded by run.py
local P, M = T.P, T.P.manager
local SOURCE = M.SOURCES.DBM

---@return number|nil eventID
local start = function(id, kind)
    DBM:FireEvent("DBM_TimerStart", id, "Smash", 12, 136025, kind or "cd", 1254530, 0, nil, false, false)
    T.step(0.2)
    return M.getEventIDFromSource(SOURCE, id)
end

T.test("a bar becomes a timer and stops", function()
    local id = start("t1")
    local info = M.getEventInfo(id)
    T.eq(info.spellName, "Smash", "name")
    T.eq(info.duration, 12, "seconds")
    T.eq(info.iconFileID, 136025, "icon")
    DBM:FireEvent("DBM_TimerStop", "t1")
    T.eq(M.getEventIDFromSource(SOURCE, "t1"), nil, "stopped")
    T.reset()
end)

T.test("icons given as a path", function()
    local path = "Interface/Icons/INV_Misc_QuestionMark"
    DBM:FireEvent("DBM_TimerStart", "t1", "Smash", 12, path, "cd", 1254530, 0, nil, false, false)
    T.step(0.2)
    T.eq(M.getEventInfo(M.getEventIDFromSource(SOURCE, "t1")).iconFileID, GetFileIDFromPath(path), "icon")
    T.reset()
end)

T.test("pausing and resuming", function()
    local id = start("t1")
    DBM:FireEvent("DBM_TimerPause", "t1")
    T.eq(M.getEventState(id), M.STATES.Paused, "state")
    DBM:FireEvent("DBM_TimerResume", "t1")
    T.eq(M.getEventState(id), M.STATES.Active, "state after resuming")
    T.reset()
end)

T.test("left out bars", function()
    T.eq(start("p1", "pull"), nil, "pull timer")
    DBM:FireEvent("DBM_TimerBegin", "t2", "Smash", 12, 136025, "cd", 1254530, 0, nil, false, false)
    T.eq(M.getEventIDFromSource(SOURCE, "t2"), nil, "disabled bar")
    T.reset()
end)

T.test("a stage starts its reminders", function()
    local difficulty = P.Difficulties[#P.Difficulties]
    P.SetReminders(999999, difficulty, { { text = "Second", CombatTime = 20, phase = 2, tag = "everyone" } })
    P.createReminders(999999, difficulty)
    T.eq(#M.getEventList(), 0, "timers in stage 1")
    DBM:FireEvent("DBM_SetStage", {}, "mod", 2)
    T.eq(#M.getEventList(), 1, "timers in stage 2")
    P.cancelSheduledReminders()
    T.reset()
end)

T.finish()
