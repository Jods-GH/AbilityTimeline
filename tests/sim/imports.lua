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

T.test("json and encoded keep everything of a reminder", function()
    local full = {
        spellId = 0, text = 'Say "hi" {rt1}\nthen C:\\run', CombatTime = 12, StartTimerAfter = 2, tag = "everyone", phase = 1,
        TTS = "run", useTTS = false, TTSTimer = 3, countdown = 0, sound = "Smash", useColor = false, glow = P.GlowTypes.PROC,
        glowWhen = "close",
    }
    for _, format in ipairs({ "json", "encoded" }) do
        full.color, full.displays = { r = 0.25, g = 0.5, b = 0.75 }, { bigIcon = false, timeline = true }
        local found = Import:ParseImportText(Import:ExportReminders({ reminders[2], full }, format, ENCOUNTER, "Boss", difficulty))
        T.eq(#found, 2, "reminders of " .. format)
        local back = found[1].CombatTime == 12 and found[1] or found[2]
        for key, value in pairs(full) do
            if type(value) ~= "table" then T.eq(back[key], value, key .. " of " .. format) end
        end
        T.eq(("%s %s %s"):format(back.color.r, back.color.g, back.color.b), "0.25 0.5 0.75", "color of " .. format)
        T.eq(back.displays.bigIcon, false, "big icon of " .. format)
        T.eq(back.displays.timeline, true, "timeline of " .. format)
        T.eq(back.displays.textHighlight, nil, "text highlight of " .. format)
    end
end)

T.test("values that can't be used are left out", function()
    local clean = Import.CleanReminder({ CombatTime = 12, text = "Soak", color = "red", countdown = "a", spellId = -1,
        sound = 5, glow = "none", displays = { bigIcon = 1 }, unknown = true })
    T.eq(clean.text, "Soak", "text")
    for _, key in ipairs({ "color", "countdown", "spellId", "sound", "glow", "displays", "unknown" }) do
        T.eq(clean[key], nil, key)
    end
    for name, item in pairs({
        ["no table"] = "Soak",
        ["no time"] = { text = "Soak" },
        ["a time that is no number"] = { text = "Soak", CombatTime = "12" },
        ["a time before the pull"] = { text = "Soak", CombatTime = -1 },
        ["a time after two hours"] = { text = "Soak", CombatTime = 7201 },
        ["neither spell nor text"] = { CombatTime = 12 },
    }) do
        T.eq(Import.CleanReminder(item), nil, name)
    end
    T.eq(Import.CleanRule({ match = "size", value = "smash" }), nil, "a rule that matches nothing known")
    T.eq(Import.CleanRule({ match = "text" }), nil, "a rule without a value")
end)

T.test("too large imports are refused", function()
    for name, text in pairs({ text = ("x"):rep(1024 * 1024 + 1), reminders = ("{time:0:10} Soak\n"):rep(2001) }) do
        local found, message = Import:ParseImportText(text)
        T.eq(#found, 0, "reminders of too much " .. name)
        T.eq(message, P.getLocalisation("ImportTooLarge"), "error of too much " .. name)
    end
end)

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
    local rules = { { match = "text", value = "smash", name = "Move" } }
    T.eq(Import:ApplyReminders(ENCOUNTER, difficulty, {}, false, rules), true, "an import of rules only")
    T.eq(count(), 2, "reminders after an import of rules only")
    T.eq(P.db.profile.timerRules[ENCOUNTER][1].name, "Move", "imported rule")
end)

T.finish()
