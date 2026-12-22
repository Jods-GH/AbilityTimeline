local P = T.P

T.test("loads", function()
    T.ok(P.db, "database")
    T.ok(P.TIMELINE_FRAME, "timeline frame")
    T.ok(next(P.Themes), "themes registered")
end)

T.test("the tour is offered until it was put off", function()
    P.IsTourDue = T.IsTourDue
    P.db.global.hasDoneTour = nil
    P.checkThemePrompt()
    T.step(0.5)
    local callout = P.GetTourCallout()
    T.ok(callout.frame:IsShown(), "the welcome is shown")
    callout.info.onBack()
    T.step(0.5)
    T.ok(not callout.frame:IsShown(), "the welcome is gone")
    T.eq(P.IsTourDue(), false, "due again")
end)

T.test("without a command the settings open", function()
    T.addon:SlashCommand("")
    T.step(0.5)
    T.ok(P.GetShownSettingsPage(), "a page is shown")
    P.closeSettings()
end)

for command, page in pairs({ iconeditor = "SpellIcons", theme = "Theme" }) do
    T.test("/at " .. command, function()
        T.addon:SlashCommand(command)
        T.step(0.5)
        T.eq(P.GetShownSettingsPage(), page, "page")
        P.closeSettings()
    end)
end

T.test("/at test shows Blizzard's test timers", function()
    T.addon:SlashCommand("test")
    T.step(0.5)
    T.eq(P.manager.hasEvents(), true, "timers")
    T.addon:SlashCommand("test clear")
    T.reset()
end)

T.test("test timers", function()
    T.addon:SlashCommand("test 20")
    T.step(0.5)
    T.eq(#P.manager.getEventList(), 1, "timers")
    T.addon:SlashCommand("test pause")
    T.eq(P.manager.hasPausedEvents(), true, "paused")
    T.addon:SlashCommand("test resume")
    T.eq(P.manager.hasPausedEvents(), false, "paused after resuming")
    T.addon:SlashCommand("test clear")
    T.step(0.5)
    T.eq(P.manager.hasEvents(), false, "timers left")
end)

for _, command in ipairs({ "version", "eventlist", "debugevents", "debugtheme", "debugtimeline", "debugui", "rect", "replay",
    "replay stop", "test help", "test labels" }) do
    T.test("/at " .. command, function()
        T.addon:SlashCommand(command)
        T.step(0.5)
        -- a command it doesn't know opens the settings, the labels are shown there
        if command ~= "test labels" then T.eq(P.GetShownSettingsPage(), nil, "settings page") end
        T.reset()
    end)
end

T.test("/at pause and resume", function()
    local id = T.timer()
    T.addon:SlashCommand("pause " .. id)
    T.eq(P.manager.getEventState(id), P.manager.STATES.Paused, "state")
    T.addon:SlashCommand("resume " .. id)
    T.eq(P.manager.getEventState(id), P.manager.STATES.Active, "state after resuming")
    T.reset()
end)

for _, command in ipairs({ "weather", "time" }) do
    T.test("/at test " .. command, function()
        T.addon:SlashCommand("test " .. command)
        T.step(0.3)
        T.addon:SlashCommand("test clear")
        T.step(0.2)
    end)
end

T.finish()
