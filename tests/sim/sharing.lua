local P = T.P
local AceComm = LibStub("AceComm-3.0")
local ENCOUNTER = 3176
local difficulty = P.Difficulties[#P.Difficulties]

---@param prefix string
---@param message string
---@param sender string
local receive = function(prefix, message, sender)
    AceComm.callbacks:Fire(prefix, message, "PARTY", sender)
end

T.test("a newer version shows only its tag", function()
    local handler = AceComm.callbacks.events.ATVersion[AceComm]
    -- the tests run a version without a tag, which takes no part in it
    for i = 1, 255 do
        local name = debug.getupvalue(handler, i)
        if not name then break end
        if name == "OWN_KEY" then debug.setupvalue(handler, i, "000100000000") end
    end
    local printed = {}
    local original = P.Print
    P.Print = function(message) table.insert(printed, message) end
    receive("ATVersion", "no version", "Someone")
    T.eq(#printed, 0, "messages without a tag")
    receive("ATVersion", "v2.3.4 |cffff0000visit example.com|r", "Someone")
    receive("ATVersion", "v2.3.5", "Someone")
    P.Print = original
    T.eq(#printed, 1, "messages of newer versions")
    T.ok(printed[1]:find("v2.3.4", 1, true), "tag")
    T.eq(printed[1]:find("visit", 1, true), nil, "text after the tag")
end)

T.test("the same player gets the same reminders once in 30 s", function()
    P.SetReminders(ENCOUNTER, difficulty, { { text = "Soak", spellId = 0, CombatTime = 12, phase = 1, tag = "everyone" } })
    P.StartExportingToChat(ENCOUNTER, difficulty)
    local sent = {}
    local original = AceComm.SendCommMessage
    AceComm.SendCommMessage = function(_, _, _, _, target) table.insert(sent, target) end
    local success, message = pcall(function()
        local request = ("request:%d:%s"):format(ENCOUNTER, difficulty)
        receive("AbilityTimeline", request, "Someone")
        receive("AbilityTimeline", request, "Someone")
        T.eq(#sent, 1, "answers to two requests")
        receive("AbilityTimeline", request, "Another")
        T.eq(sent[2], "Another", "answer to another player")
        receive("AbilityTimeline", "request:1:" .. difficulty, "Someone")
        T.eq(#sent, 2, "answers after a request for what wasn't shared")
        T.step(31, 0.5)
        receive("AbilityTimeline", request, "Someone")
        T.eq(#sent, 3, "answers after 30 s")
    end)
    AceComm.SendCommMessage = original
    P.SetReminders(ENCOUNTER, difficulty, {})
    if not success then error(message, 0) end
end)

T.finish()
