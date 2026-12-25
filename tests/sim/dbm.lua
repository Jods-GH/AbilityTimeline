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

T.test("a bar gets another duration", function()
    local played = {}
    local original = PlaySoundFile
    PlaySoundFile = function(file) table.insert(played, file) end
    local success, message = pcall(function()
        P.db.profile.timerRules = { [999999] = { { value = "1254530", sound = "Interface/smash.ogg" } } }
        P.createReminders(999999, P.Difficulties[1])
        start("t1")
        T.step(1.8)
        DBM:FireEvent("DBM_TimerUpdate", "t1", 2, 20)
        T.ok(math.abs(M.getEventRemainingTime(M.getEventIDFromSource(SOURCE, "t1")) - 18) < 0.1, "time left")
        T.step(11)
        T.eq(#played, 0, "sounds at the time of the old duration")
        T.step(3)
        T.eq(#played, 1, "sounds 5 s before the end")
    end)
    PlaySoundFile = original
    P.db.profile.timerRules = nil
    P.cancelSheduledReminders()
    if not success then error(message, 0) end
    T.reset()
end)

T.test("DBM's own setting to hide its bars comes back", function()
    local give = {
        ["after the encounter"] = function() DBM:FireEvent("DBM_ResumeBlizzAPI") end,
        ["at a logout"] = function() P.db.callbacks:Fire("OnDatabaseShutdown", P.db) end,
    }
    for name, back in pairs(give) do
        DBM.Options.HideDBMBars = true
        DBM:FireEvent("DBM_IgnoreBlizzAPI")
        T.eq(DBM.Options.HideDBMBars, false, "bars hidden during the encounter")
        back()
        T.eq(DBM.Options.HideDBMBars, true, "bars hidden " .. name)
    end
    DBM.Options.HideDBMBars = false
    DBM:FireEvent("DBM_IgnoreBlizzAPI")
    DBM:FireEvent("DBM_ResumeBlizzAPI")
    T.eq(DBM.Options.HideDBMBars, false, "bars hidden by a player who shows them")
end)

T.test("hiding DBM's bars follows both settings", function()
    local profile = P.db.profile
    local bars, emphasised = profile.disableBossModsBars, profile.disableBossModsEmphasisedBars
    for _, case in ipairs({ { true, true }, { true, false }, { false, true }, { true, true } }) do
        profile.disableBossModsBars, profile.disableBossModsEmphasisedBars = case[1], case[2]
        M.refreshBossModBars()
        local name = (" with %s and %s"):format(tostring(case[1]), tostring(case[2]))
        T.eq(DBT.Options.Alpha < 0.01, case[1], "bars hidden" .. name)
        T.eq(DBT.Options.HugeAlpha < 0.01, case[2], "huge bars hidden" .. name)
    end
    profile.disableBossModsBars, profile.disableBossModsEmphasisedBars = false, false
    M.refreshBossModBars()
    T.eq(DBT.Options.Skin, "DBM", "skin with both shown")
    profile.disableBossModsBars, profile.disableBossModsEmphasisedBars = bars, emphasised
    M.refreshBossModBars()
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
