local P = T.P
local sent = {}
hooksecurefunc(C_ChatInfo, "SendChatMessage", function(message, chatType)
    if chatType == "DND" then table.insert(sent, message) end
end)

local pull = function()
    wipe(sent)
    T.addon:ENCOUNTER_START("ENCOUNTER_START", 999999, "Test", 16, 20, 16)
end

local finish = function()
    T.addon:ENCOUNTER_END("ENCOUNTER_END", 999999, "Test", 16, 20, 16, 1)
    T.step(1.1)
end

T.test("no message unless it is turned on", function()
    P.db.profile.enableDNDMessage = false
    pull()
    finish()
    T.eq(#sent, 0, "messages")
end)

T.test("the message names the boss and the difficulty", function()
    P.db.profile.enableDNDMessage = true
    pull()
    T.eq(#sent, 1, "messages")
    T.ok(sent[1]:find("Test", 1, true), "boss")
    T.ok(sent[1]:find(GetDifficultyInfo(16), 1, true), "difficulty")
    T.eq(UnitIsDND("player"), true, "busy during the encounter")
    finish()
    T.eq(UnitIsDND("player"), false, "busy after it")
end)

T.test("the message of a key names when its time is over", function()
    P.db.profile.enableDNDMessage = true
    wipe(sent)
    local values = {
        [C_ChallengeMode] = {
            GetActiveKeystoneInfo = function() return 12, {}, true end,
            GetActiveChallengeMapID = function() return 1 end,
            GetMapUIInfo = function() return "Test", 1, 1800 end,
        },
        [C_DateAndTime] = {
            GetCurrentCalendarTime = function()
                return { year = 2026, month = 12, monthDay = 25, weekday = 6, hour = 19, minute = 35 }
            end,
        },
    }
    local originals = {}
    for namespace, functions in pairs(values) do
        for name, value in pairs(functions) do
            originals[name] = namespace[name]
            namespace[name] = value
        end
    end
    local success, message = pcall(T.addon.CHALLENGE_MODE_START, T.addon)
    for namespace, functions in pairs(values) do
        for name in pairs(functions) do namespace[name] = originals[name] end
    end
    C_ChatInfo.SendChatMessage("", "DND")
    P.db.char.dndActive = nil
    if not success then error(message, 0) end
    T.ok(sent[1]:find("20:05", 1, true), "time in " .. sent[1])
end)

T.test("a status the player set is kept", function()
    P.db.profile.enableDNDMessage = true
    C_ChatInfo.SendChatMessage("Dinner", "DND")
    pull()
    T.eq(#sent, 0, "messages")
    finish()
    T.eq(UnitIsDND("player"), true, "busy after the encounter")
    C_ChatInfo.SendChatMessage("", "DND")
end)

T.finish()
