local P, Import = T.P, T.P.ImportUtil
local ENCOUNTER = 999999
local difficulty = P.Difficulties[#P.Difficulties]
-- MRT notes only keep who a text is for when it is a player of the group
local reminders = {
    { spellId = 0, text = "Soak", CombatTime = 12, tag = UnitName("player"), phase = 2 },
    { spellId = 1254530, CombatTime = 75, CombatTimeDelay = 4 },
}

---@param format string
---@return string
local export = function(format)
    return Import:ExportReminders(reminders, format, ENCOUNTER, "Boss", difficulty)
end

for _, format in ipairs({ "encoded", "json", "mrt", "viserio" }) do
    T.test(format .. " comes back as it was", function()
        local found, message = Import:ParseImportText(export(format))
        T.eq(message, nil, "error")
        T.eq(Import.lastParsedFormat, format, "format")
        T.eq(#found, 2, "reminders")
        table.sort(found, function(a, b) return a.CombatTime < b.CombatTime end)
        T.eq(found[1].CombatTime, 12, "time")
        T.eq(found[1].text, "Soak", "text")
        T.eq(found[1].tag, reminders[1].tag, "who it is for")
        T.eq(found[1].phase, 2, "stage")
        T.eq(found[2].CombatTime, 75, "time of the second")
        T.eq(found[2].tag or "everyone", "everyone", "who the second is for")
        T.eq(found[2].spellId, 1254530, "spell")
        if format == "encoded" or format == "json" then
            T.eq(Import.lastParsedDifficulty, difficulty, "difficulty")
            T.eq(found[2].CombatTimeDelay, 4, "how long it stays")
        end
    end)
end

T.test("boss timer rules come along", function()
    P.db.profile.timerRules = { [ENCOUNTER] = { { match = "text", value = "smash", name = "Move" } } }
    local texts = { encoded = export("encoded"), json = export("json") }
    P.db.profile.timerRules = nil
    for format, text in pairs(texts) do
        Import:ParseImportText(text)
        local rules = Import.lastParsedRules
        T.eq(#rules, 1, "rules of " .. format)
        T.eq(rules[1].value, "smash", "value of " .. format)
        T.eq(rules[1].name, "Move", "name of " .. format)
    end
end)

local encoded, json = export("encoded"), export("json")
for name, text in pairs({
    ["nothing"] = "",
    ["prose"] = "please import this",
    ["a cut off code"] = encoded:sub(1, math.floor(#encoded / 2)),
    ["JSON cut off in its first reminder"] = json:sub(1, json:find('"time"') + 6),
}) do
    T.test(name .. " is refused", function()
        local found, message = Import:ParseImportText(text)
        T.eq(#found, 0, "reminders")
        T.ok(message, "error text")
    end)
end

T.test("merging and replacing", function()
    P.SetReminders(ENCOUNTER, difficulty, { { spellId = 0, text = "Mine", CombatTime = 3, tag = "everyone" } })
    local count = function() return #P.GetReminders(ENCOUNTER, difficulty) end
    T.eq(Import:ApplyReminders(ENCOUNTER, difficulty, reminders, true), true, "merged")
    T.eq(count(), 3, "reminders after merging")
    Import:ApplyReminders(ENCOUNTER, difficulty, reminders, true)
    T.eq(count(), 3, "reminders after the same import again")
    Import:ApplyReminders(ENCOUNTER, difficulty, reminders, false)
    T.eq(count(), 2, "reminders after replacing")
    T.eq(Import:ApplyReminders(ENCOUNTER, difficulty, {}, false), false, "an empty import")
    T.eq(count(), 2, "reminders after an empty import")
end)

T.finish()
