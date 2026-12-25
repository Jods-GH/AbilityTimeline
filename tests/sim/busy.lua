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
