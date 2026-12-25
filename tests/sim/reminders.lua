local P, M = T.P, T.P.manager
local ENCOUNTER, OTHER = 3176, 999999
local difficulty = P.Difficulties[#P.Difficulties]
local REMINDER = M.SOURCES.Reminder

---@return table[]
local running = function()
    local infos = {}
    for _, id in ipairs(M.getEventList()) do
        local info = M.getEventInfo(id)
        if info.source == REMINDER then table.insert(infos, info) end
    end
    return infos
end

---@param reminders table[]
local start = function(reminders)
    for _, reminder in ipairs(reminders) do reminder.tag = reminder.tag or "everyone" end
    P.SetReminders(OTHER, difficulty, reminders)
    P.createReminders(OTHER, difficulty)
    T.step(0.1)
end

local stop = function()
    P.cancelSheduledReminders()
    T.reset()
end

T.test("reminders start with the encounter", function()
    start({ { text = "Soak", CombatTime = 12 }, { text = "Later", CombatTime = 30, StartTimerAfter = 5 } })
    local shown = running()
    T.eq(#shown, 1, "reminders at the start")
    T.eq(shown[1].spellName, "Soak", "text")
    T.eq(shown[1].duration, 12, "seconds")
    T.step(5)
    T.eq(#running(), 2, "reminders after 5 s")
    T.step(8)
    T.eq(#running(), 1, "reminders after the first one's end")
    stop()
end)

T.test("cancelled reminders don't start any more", function()
    start({ { text = "Later", CombatTime = 30, StartTimerAfter = 3 } })
    P.cancelSheduledReminders()
    T.step(4)
    T.eq(#running(), 0, "reminders")
    stop()
end)

T.test("a pull right after another starts the reminders anew", function()
    local reminders = { { text = "Soak", CombatTime = 12 }, { text = "Later", CombatTime = 30, StartTimerAfter = 5 } }
    start(reminders)
    T.step(3)
    start(reminders)
    T.eq(#running(), 1, "reminders at the start")
    T.ok(M.getEventRemainingTime(running()[1].id) > 11, "it starts over")
    T.step(6)
    T.eq(#running(), 2, "reminders after 6 s")
    stop()
end)

T.test("reminders of a stage", function()
    start({ { text = "First", CombatTime = 20 }, { text = "Second", CombatTime = 20, phase = 2 } })
    T.eq(running()[1].spellName, "First", "stage 1")
    P.SetReminderStage(2)
    T.step(0.1)
    local shown = running()
    T.eq(#shown, 1, "reminders of stage 2")
    T.eq(shown[1].spellName, "Second", "stage 2")
    stop()
end)

T.test("replays at a speed", function()
    P.SetReminders(OTHER, difficulty, { { text = "Soak", CombatTime = 20, tag = "everyone" } })
    T.eq(P.startReminderReplay(OTHER, { speed = 2, difficulty = difficulty }), true, "started")
    T.step(5)
    local _, stage, time = P.GetReminderReplayState()
    T.eq(stage, 1, "stage")
    T.ok(math.abs(time - 10) < 0.3, "10 s of the encounter after 5 s")
    T.ok(math.abs(M.getEventRemainingTime(running()[1].id) - 10) < 0.3, "10 s left")
    P.stopReminderReplay()
    T.eq(P.GetReminderReplayState(), nil, "state")
    T.eq(#running(), 0, "reminders left")
    T.reset()
end)

T.test("no replay during an encounter", function()
    start({ { text = "Soak", CombatTime = 20 } })
    T.eq(P.startReminderReplay(OTHER, { difficulty = difficulty }), false, "started")
    stop()
end)

T.test("boss timer rules", function()
    local bySpell, byText = { value = "123", name = "spell" }, { value = "SMASH", match = "text", name = "text" }
    local limited = { value = "123", name = "limited", difficulties = {} }
    P.db.profile.timerRules = { [OTHER] = { bySpell, byText } }
    T.eq(P.GetTimerRule(123, "x"), nil, "outside of an encounter")
    P.createReminders(OTHER, difficulty)
    T.eq(P.GetTimerRule(123, "x"), bySpell, "by spell")
    T.eq(P.GetTimerRule(5, "Big Smash (2)"), byText, "by a part of the text")
    T.eq(P.GetTimerRule(5, "x"), nil, "without a match")
    table.insert(P.db.profile.timerRules[OTHER], limited)
    T.eq(P.GetTimerRule(123, "x"), limited, "the rule for this difficulty goes first")
    limited.difficulties[difficulty] = false
    T.eq(P.GetTimerRule(123, "x"), bySpell, "not on this difficulty")
    P.db.profile.timerRules = nil
    stop()
end)

T.test("broken values of saved reminders and rules are left out", function()
    start({ { text = "Soak", CombatTime = 12, color = "red", countdown = "3" } })
    T.eq(running()[1].countdown, 3, "countdown")
    T.eq(running()[1].glowColor, nil, "color")
    local overrides = P.GetTimerRuleOverrides({ color = "red", countdown = "3" })
    T.eq(overrides.countdown, 3, "countdown of a rule")
    T.eq(overrides.customColor, nil, "color of a rule")
    stop()
end)

T.test("shipped boss timings", function()
    T.eq(type(P.BossTimings[ENCOUNTER][difficulty]), "function", "timings before they are read")
    local timings = P.GetBossTimings(ENCOUNTER, difficulty)
    T.ok(timings and #timings.stages[1].casts > 0, "casts")
    T.eq(P.GetBossTimings(ENCOUNTER, difficulty), timings, "read again")
    for encounterID, difficulties in pairs(P.BossTimings) do
        for key in pairs(difficulties) do
            T.ok(next(P.GetBossTimings(encounterID, key).stages), "stages of " .. encounterID .. " " .. key)
        end
    end
    T.eq(P.GetBossTimings(OTHER, difficulty), nil, "of an unknown encounter")
end)

T.finish()
