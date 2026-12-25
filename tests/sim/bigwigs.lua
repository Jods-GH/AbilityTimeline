-- the newest BigWigs, downloaded and loaded by run.py
local P, M = T.P, T.P.manager
local SOURCE = M.SOURCES.BigWigs
C_AddOns.LoadAddOn("BigWigs_Core")
C_AddOns.LoadAddOn("BigWigs_Plugins")
T.step(1)

---@return number|nil eventID
local start = function(text)
    BigWigsLoader:SendMessage("BigWigs_StartBar", nil, nil, text, 12, 136025)
    T.step(0.2)
    return M.getEventIDFromSource(SOURCE, text)
end

T.test("a bar becomes a timer and stops", function()
    local info = M.getEventInfo(start("Smash"))
    T.eq(info.spellName, "Smash", "name")
    T.eq(info.duration, 12, "seconds")
    T.eq(info.iconFileID, 136025, "icon")
    BigWigsLoader:SendMessage("BigWigs_StopBar", nil, "Smash")
    T.eq(M.getEventIDFromSource(SOURCE, "Smash"), nil, "stopped")
    T.reset()
end)

T.test("pausing and resuming", function()
    local id = start("Smash")
    BigWigsLoader:SendMessage("BigWigs_PauseBar", nil, "Smash")
    T.eq(M.getEventState(id), M.STATES.Paused, "state")
    BigWigsLoader:SendMessage("BigWigs_ResumeBar", nil, "Smash")
    T.eq(M.getEventState(id), M.STATES.Active, "state after resuming")
    T.reset()
end)

T.test("left out and stopped bars", function()
    T.eq(start("Pull"), nil, "pull timer")
    start("Smash")
    start("Slam")
    BigWigsLoader:SendMessage("BigWigs_StopBars")
    T.eq(#M.getEventList(), 0, "timers left")
    T.reset()
end)

T.finish()
