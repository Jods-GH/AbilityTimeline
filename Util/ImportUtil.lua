local appName, app = ...
---@class AbilityTimeline
local private = app
local CustomNames = C_AddOns.IsAddOnLoaded("CustomNames") and LibStub("CustomNames")
private.ImportUtil = private.ImportUtil or {}
local ImportUtil = private.ImportUtil
-- the version of the !AT exports and the JSON's exportVersion: strings of a newer version are refused, older ones
-- are read the way their version wrote them. 1 had no version (!AT:), 2 added the boss timer rules
local EXPORT_VERSION = 2
local IMPORT_PREFIX = "!AT" .. EXPORT_VERSION .. ":"
-- the keys of a boss timer rule (Plugins/TimerRules.lua) in the !AT exports
local RULE_KEYS = {
    "match", "value", "name", "color", "useColor", "glow", "glowWhen", "glowSelection", "displays", "countdown", "TTS", "useTTS",
    "TTSTimer", "sound", "changes", "difficulties",
}
-- the reminder keys the !AT: strings carry
local ENCODED_KEYS = {
    "name", "spellId", "CombatTime", "CombatTimeDelay", "StartTimerAfter", "severity", "effectTypes", "tag", "phase",
    "text", "TTS", "useTTS", "TTSTimer", "dur", "countdown", "sound", "glowunit", "displays", "color", "useColor", "glow",
    "glowWhen", "glowSelection", "changes",
}
-- the reminder keys of the JSON export's flat objects and what they are called there
local JSON_KEYS = {
    time = "CombatTime", spellId = "spellId", name = "name", text = "text", tag = "tag", phase = "phase",
    duration = "CombatTimeDelay", severity = "severity", effectTypes = "effectTypes",
}
-- the keys it lists beside them, in reminderDetails
local JSON_DETAIL_KEYS = {
    "StartTimerAfter", "TTS", "useTTS", "TTSTimer", "dur", "countdown", "sound", "glowunit", "displays", "color", "useColor",
    "glow", "glowWhen", "glowSelection",
}
local MAX_IMPORT_LENGTH = 1024 * 1024
local MAX_IMPORT_ITEMS = 2000
local MAX_TIME = 7200
local MAX_ID = 2 ^ 31 - 1

local cleanNumber = function(value)
    return private.CooldownText.IsFinite(value) and value or nil
end
local cleanID = function(value)
    return cleanNumber(value) and value >= 0 and value <= MAX_ID and value % 1 == 0 and value or nil
end
local cleanString = function(value)
    return type(value) == "string" and value or nil
end
local cleanBoolean = function(value)
    if type(value) == "boolean" then return value end
end
local cleanDisplays = function(value)
    if type(value) ~= "table" then return end
    local displays
    for _, display in ipairs({ "timeline", "bigIcon", "textHighlight" }) do
        if type(value[display]) == "boolean" then
            displays = displays or {}
            displays[display] = value[display]
        end
    end
    return displays
end
local cleanDifficulties = function(value)
    if type(value) ~= "table" then return end
    local difficulties
    for _, difficulty in ipairs(private.Difficulties) do
        if value[difficulty] == false then
            difficulties = difficulties or { normal = true, heroic = true, mythic = true }
            difficulties[difficulty] = false
        end
    end
    return difficulties
end

-- what each field of an imported reminder or boss timer rule can hold, nil leaves the field out
local FIELDS = {
    spellId = cleanID,
    iconId = cleanID,
    CombatTime = cleanNumber,
    CombatTimeDelay = cleanNumber,
    StartTimerAfter = cleanNumber,
    severity = cleanNumber,
    effectTypes = cleanNumber,
    phase = cleanNumber,
    TTSTimer = cleanNumber,
    dur = cleanNumber,
    countdown = cleanNumber,
    name = cleanString,
    spellName = cleanString,
    text = cleanString,
    tag = cleanString,
    sound = cleanString,
    glowunit = cleanString,
    useTTS = cleanBoolean,
    useColor = cleanBoolean,
    TTS = function(value) return cleanBoolean(value) or cleanString(value) end,
    color = function(value) return private.CooldownText.IsColor(value) and value or nil end,
    glow = function(value) return private.GlowTypes[value] and value or nil end,
    glowWhen = function(value) return (value == "close" or value == "custom") and value or nil end,
    displays = cleanDisplays,
    changes = function(value) return private.CooldownText.CleanChanges(value) end,
    glowSelection = function(value) return private.CooldownText.CleanSelection(value) end,
}

---@param item any
---@return table|nil -- the known fields that hold what they should
local cleanFields = function(item)
    if type(item) ~= "table" then return end
    local clean = {}
    for key, cleanValue in pairs(FIELDS) do
        if item[key] ~= nil then
            clean[key] = cleanValue(item[key])
        end
    end
    return clean
end

---@param item any
---@return table|nil -- nil without a usable time or without both a spell and a text
ImportUtil.CleanReminder = function(item)
    local clean = cleanFields(item)
    if not clean or not clean.CombatTime or clean.CombatTime < 0 or clean.CombatTime > MAX_TIME or
        not clean.spellId and not clean.text then
        return nil
    end
    return clean
end

---@param item any
---@return table|nil -- nil without what the rule matches
ImportUtil.CleanRule = function(item)
    local clean = cleanFields(item)
    if not clean or item.match ~= "spell" and item.match ~= "text" or not cleanNumber(item.value) and not cleanString(item.value) then
        return nil
    end
    clean.match = item.match
    clean.value = tostring(item.value)
    clean.difficulties = cleanDifficulties(item.difficulties)
    return clean
end

-- Parse time string in mm:ss or seconds format
---@param timeStr string Time as "mm:ss" or "seconds"
---@return number|nil parsed time in seconds
local function parseTime(timeStr)
    if not timeStr then return nil end

    -- Remove leading/trailing whitespace
    timeStr = timeStr:gsub("^%s+", ""):gsub("%s+$", "")

    -- Try to match mm:ss or mm:ss.s (seconds may contain fraction)
    local minutes, seconds = string.match(timeStr, "^(%d+):(%d+%.?%d*)$")
    if minutes and seconds then
        return tonumber(minutes) * 60 + tonumber(seconds)
    end

    -- Try as plain seconds
    local secs = tonumber(timeStr)
    if secs then
        return secs
    end

    return nil
end

---@param spellId number|nil
---@param text string|nil
---@param time number
---@param phase number
---@return table reminder with the spell's name and icon
local function newReminder(spellId, text, time, phase)
    spellId = cleanID(spellId)
    local spellInfo = spellId and spellId > 0 and C_Spell.GetSpellInfo(spellId)
    return {
        name = text or spellInfo and spellInfo.name or (spellId and "Spell " .. spellId) or "Unknown",
        text = text,
        spellId = spellId or 0,
        spellName = spellInfo and spellInfo.name,
        iconId = spellInfo and spellInfo.iconID or 134400,
        CombatTime = time,
        CombatTimeDelay = 0,
        StartTimerAfter = 0,
        severity = 1,
        effectTypes = 0,
        phase = phase,
    }
end

---@param item any -- the fields of an exported reminder
---@return table|nil
local createReminder = function(item)
    item = ImportUtil.CleanReminder(item)
    if not item then return nil end
    local reminder = newReminder(item.spellId, item.text, item.CombatTime, item.phase or 1)
    for key, value in pairs(item) do
        reminder[key] = value
    end
    return reminder
end

-- Parse single MRT note line: {time:1:30,p2} Name {spell:123} Name2 {spell:456} or {time:0:25} text
---@param line string MRT note line
---@return table|nil parsed reminders of the line
local function parseMRTLine(line)
    local timeStr = line and string.match(line, "{time:([^}]+)}")
    if not timeStr then return nil end

    local timeText, options = strsplit(",", timeStr, 2)
    local time = parseTime(timeText)
    if not time then return nil end

    local phase = 1
    for option in (options or ""):gmatch("[^,]+") do
        local phaseText = option:match("^p:?(.+)$")
        if phaseText then
            -- named and global (p:g2) phases can't be followed
            phase = tonumber(phaseText)
            if not phase then return nil end
        elseif option:find("^%u%u%u:") or option == "e" then
            -- timers started by combat log or custom events
            return nil
        end
    end

    local rest = line:gsub("{time:[^}]+}", ""):gsub("|+c%x%x%x%x%x%x%x%x", ""):gsub("|+r", "")
    local reminders = {}
    for name, spellId in rest:gmatch("([^%s{}]*)%s*{spell:(%d+)}") do
        local reminder = newReminder(tonumber(spellId), nil, time, phase)
        reminder.tag = name ~= "" and name or nil
        table.insert(reminders, reminder)
    end
    if #reminders == 0 then
        local text = strtrim((rest:gsub("{[^}]*}", "")))
        if text == "" then return nil end
        -- "Name text" when the name is someone of the group
        local name, nameText = text:match("^(%S+)%s+(.+)$")
        local isMember = name and (name:lower() == UnitName("player"):lower() or UnitInRaid(name) or UnitInParty(name))
        local reminder = newReminder(nil, isMember and nameText or text, time, phase)
        reminder.tag = isMember and name or nil
        table.insert(reminders, reminder)
    end
    return reminders
end

-- Parse MRT note format (plain text with {time:} and {spell:} markers)
---@param mrtText string Complete MRT note text
---@return table array of parsed reminders
function ImportUtil:ParseMRTFormat(mrtText)
    local reminders = {}

    -- Split by lines
    local lines = {}
    for line in mrtText:gmatch("[^\n\r]+") do
        table.insert(lines, line)
    end

    private.Debug("Split into " .. #lines .. " lines")

    for i, line in ipairs(lines) do
        local lineReminders = parseMRTLine(line)
        if lineReminders then
            for _, reminder in ipairs(lineReminders) do
                table.insert(reminders, ImportUtil.CleanReminder(reminder))
            end
        else
            private.Debug("Failed to parse line " .. i)
        end
    end

    private.Debug("ParseMRTFormat returning " .. #reminders .. " reminders")
    return reminders
end

-- Parse Viserio format
---@param viserioText string Viserio format text
---@return table array of parsed reminders
---@return number|nil encounterID from first line
---@return string|nil encounterName from first line
function ImportUtil:ParseViserioFormat(viserioText)
    local reminders = {}
    local encounterID = nil
    local encounterName = nil

    -- Split by lines
    local lines = {}
    for line in viserioText:gmatch("[^\n\r]+") do
        table.insert(lines, line)
    end

    if #lines == 0 then
        return reminders, encounterID, encounterName
    end

    -- the first line can be "EncounterID:number;Name:string", notes copied without it start with the reminders
    encounterID = tonumber(lines[1]:match("^EncounterID:(%d+)"))
    encounterName = encounterID and lines[1]:match("Name:([^;]+)")
    self.lastParsedDifficulty = private.GetDifficultyFromText(encounterID and lines[1]:match("Difficulty:([^;]+)"))

    for i = encounterID and 2 or 1, #lines do
        local params = {}
        for param in lines[i]:gmatch("([^;]+)") do
            local key, value = param:match("^%s*([%w]+)%s*:%s*(.-)%s*$")
            if key and value ~= "" then
                params[key:lower()] = value
            end
        end

        local time = parseTime(params.time)
        if time then
            local TTS = params.tts
            if TTS == "true" then
                TTS = true
            elseif TTS == "false" then
                TTS = nil
            end
            local reminder = newReminder(tonumber(params.spellid), params.text, time, tonumber(params.ph) or 1)
            reminder.tag = params.tag
            reminder.dur = tonumber(params.dur)
            reminder.TTS = TTS
            reminder.TTSTimer = tonumber(params.ttstimer)
            reminder.countdown = tonumber(params.countdown)
            reminder.sound = params.sound
            reminder.glowunit = params.glowunit
            table.insert(reminders, ImportUtil.CleanReminder(reminder))
        end
    end

    return reminders, encounterID, encounterName
end

---the items of a decoded list by their position, with the ones of the lists beside it added
---@param list any
---@param read function -- (item) returns the item's fields
---@param key string -- what the lists beside it call the position
---@param ... any -- the lists beside it
---@return table[]
local readJSONList = function(list, read, key, ...)
    local items = {}
    for index, item in ipairs(type(list) == "table" and list or {}) do
        items[index] = type(item) == "table" and read(item) or {}
    end
    for i = 1, select("#", ...) do
        local beside = select(i, ...)
        for _, details in ipairs(type(beside) == "table" and beside or {}) do
            local item = type(details) == "table" and items[details[key]]
            if item then
                for _, detailKey in ipairs(JSON_DETAIL_KEYS) do
                    if details[detailKey] ~= nil then item[detailKey] = details[detailKey] end
                end
                item.changes = details.changes or item.changes
            end
        end
    end
    return items
end

---@param data table -- the decoded JSON export
---@param reminders table[] -- gets the reminders
---@param rules table[] -- gets the boss timer rules
local readJSONData = function(data, reminders, rules)
    for _, item in ipairs(readJSONList(data.reminders, function(object)
        local item = { iconId = object.iconId }
        for key, field in pairs(JSON_KEYS) do
            item[field] = object[key]
        end
        return item
    end, "reminder", data.reminderDetails, data.reminderLanes)) do
        table.insert(reminders, createReminder(item))
    end
    for _, item in ipairs(readJSONList(data.rules, function(object)
        return ImportUtil.ParseJSONRule(object, object.match)
    end, "rule", data.ruleLanes)) do
        table.insert(rules, ImportUtil.CleanRule(item))
    end
end

-- Parse JSON format
---@param jsonText string JSON text containing reminder data
---@return table array of parsed reminders
---@return number|nil encounterID
---@return table|nil rules
---@return string|nil errorMsg
function ImportUtil:ParseJSONFormat(jsonText)
    local reminders = {}
    local rules = {}
    local encounterID = nil
    local version = tonumber(jsonText:match('"exportVersion"%s*:%s*(%d+)')) or 1
    if version > EXPORT_VERSION then
        return reminders, nil, rules, private.getLocalisation("ImportNewerVersion")
    end

    self.lastParsedDifficulty = private.GetDifficultyFromText(jsonText:match('"difficulty"%s*:%s*"([^"]*)"'))

    -- Extract encounterID from top-level JSON
    local encounterId = tonumber(jsonText:match('"encounterId"%s*:%s*(%d+)')) or
    tonumber(jsonText:match('encounterId%s*:%s*(%d+)'))
    if encounterId then
        encounterID = encounterId
    end

    -- the whole text decoded, what is listed beside the reminders and rules belongs to them by position
    if C_EncodingUtil and C_EncodingUtil.DeserializeJSON then
        local decoded, data = pcall(C_EncodingUtil.DeserializeJSON, jsonText)
        if decoded and type(data) == "table" then
            readJSONData(data, reminders, rules)
        end
    end
    if #reminders > 0 or #rules > 0 then
        return reminders, encounterID, rules
    end

    -- notes that are no valid JSON or are built differently: every object without anything nested is looked at
    for match in jsonText:gmatch("{[^{}]*}") do
        local ruleMatch = match:match('"match"%s*:%s*"([^"]*)"')
        if ruleMatch then
            table.insert(rules, ImportUtil.CleanRule(ImportUtil.ParseJSONRule(match, ruleMatch)))
        end
        table.insert(reminders, createReminder({
            CombatTime = tonumber(match:match('"time"%s*:%s*([%d%.]+)')),
            spellId = tonumber(match:match('"spellId"%s*:%s*(%d+)')),
            name = match:match('"name"%s*:%s*"([^"]*)"'),
            text = match:match('"text"%s*:%s*"([^"]*)"'),
            iconId = tonumber(match:match('"iconId"%s*:%s*(%d+)')),
            phase = tonumber(match:match('"phase"%s*:%s*([%d%.]+)')),
            CombatTimeDelay = tonumber(match:match('"duration"%s*:%s*([%d%.]+)')),
            severity = tonumber(match:match('"severity"%s*:%s*(%d+)')),
            effectTypes = tonumber(match:match('"effectTypes"%s*:%s*(%d+)')),
            tag = match:match('"tag"%s*:%s*"([^"]*)"'),
        }))
    end
    return reminders, encounterID, rules
end

---a boss timer rule of the JSON export, its color and displays are flat keys there
---@param object string|table -- the rule's JSON object, as text when it could not be decoded
---@param match string
---@return table
ImportUtil.ParseJSONRule = function(object, match)
    local isText = type(object) == "string"
    local stringOf = function(key)
        if isText then return object:match('"' .. key .. '"%s*:%s*"([^"]*)"') end
        return cleanString(object[key])
    end
    local numberOf = function(key)
        if isText then return tonumber(object:match('"' .. key .. '"%s*:%s*(%-?[%d%.]+)')) end
        return cleanNumber(object[key])
    end
    local boolOf = function(key)
        if isText then return object:match('"' .. key .. '"%s*:%s*(%a+)') end
        return tostring(object[key])
    end
    local rule = {
        match = match,
        value = stringOf("value") or tostring(numberOf("value") or ""),
        name = stringOf("name"),
        glow = stringOf("glow"),
        glowWhen = stringOf("glowWhen"),
        countdown = numberOf("countdown"),
        TTS = stringOf("TTS") or (boolOf("TTS") == "true" or nil),
        TTSTimer = numberOf("TTSTimer"),
        sound = stringOf("sound"),
    }
    if numberOf("colorR") then
        rule.color = { r = numberOf("colorR"), g = numberOf("colorG") or 1, b = numberOf("colorB") or 1 }
    end
    if boolOf("useColor") == "false" then
        rule.useColor = false
    end
    if boolOf("useTTS") == "false" then
        rule.useTTS = false
    end
    for _, display in ipairs({ "timeline", "bigIcon", "textHighlight" }) do
        if boolOf("show_" .. display) == "false" then
            rule.displays = rule.displays or { timeline = true, bigIcon = true, textHighlight = true }
            rule.displays[display] = false
        end
    end
    for _, difficulty in ipairs(private.Difficulties) do
        if boolOf("difficulty_" .. difficulty) == "false" then
            rule.difficulties = rule.difficulties or { normal = true, heroic = true, mythic = true }
            rule.difficulties[difficulty] = false
        end
    end
    return rule
end

---@param importText string Raw import text
---@return table parsed reminders
---@return string|nil error message if parsing failed
function ImportUtil:ParseImportText(importText)
    self.lastParsedDifficulty = nil
    self.lastParsedRules = {}
    if importText and #importText > MAX_IMPORT_LENGTH then
        return {}, private.getLocalisation("ImportTooLarge")
    end
    local reminders, errorMsg = self:ParseAnyFormat(importText)
    if #reminders + #self.lastParsedRules > MAX_IMPORT_ITEMS then
        self.lastParsedRules = {}
        return {}, private.getLocalisation("ImportTooLarge")
    end
    return reminders, errorMsg
end

-- Auto-detect format and parse
---@param importText string Raw import text
---@return table parsed reminders
---@return string|nil error message if parsing failed
function ImportUtil:ParseAnyFormat(importText)
    if not importText or importText == "" then
        return {}, "Empty import text"
    end

    -- Trim whitespace
    importText = importText:gsub("^%s+", ""):gsub("%s+$", "")
    self.lastParsedEncounterID = nil
    self.lastParsedEncounterName = nil
    -- the format found: encoded, viserio, json or mrt
    self.lastParsedFormat = nil

    -- Try encoded format first: !AT: (version 1) or !AT<version>:
    if importText:match("^!AT%d*:[A-Za-z0-9+/=]+$") and #importText > 50 then
        private.Debug("Detected encoded format")
        local reminders, rules, errorMsg = self:ParseEncodedFormat(importText)
        if errorMsg then
            return {}, errorMsg
        end
        self.lastParsedRules = rules
        if #reminders > 0 or #rules > 0 then
            self.lastParsedFormat = "encoded"
            return reminders
        end
    end

    -- Try Viserio format (starts with "EncounterID:" or directly with the reminders)
    if importText:match("^EncounterID:%d+") or importText:match("^ph:") or importText:match("^time:") then
        private.Debug("Detected Viserio format")
        local reminders, encounterID, encounterName = self:ParseViserioFormat(importText)
        if #reminders > 0 then
            -- Store encounter info for later use
            self.lastParsedEncounterID = encounterID
            self.lastParsedEncounterName = encounterName
            self.lastParsedFormat = "viserio"
            return reminders
        end
    end

    -- Try JSON format (starts with { and contains quoted keys or unquoted keys with colons)
    if importText:sub(1, 1) == "{" and (importText:match('"[%w_]+"%s*:') or importText:match('[%w_]+%s*:')) then
        private.Debug("Detected JSON format")
        local reminders, encounterID, rules, errorMsg = self:ParseJSONFormat(importText)
        if errorMsg then
            return {}, errorMsg
        end
        self.lastParsedRules = rules
        if #reminders > 0 or #rules > 0 then
            self.lastParsedFormat = "json"
            -- Store encounter ID if found in JSON
            if encounterID then
                self.lastParsedEncounterID = encounterID
            end
            return reminders
        end
    end

    -- Try MRT format (contains {time:} markers)
    if string.find(importText, "{time:") then
        private.Debug("Detected MRT format")
        local reminders = self:ParseMRTFormat(importText)
        if #reminders > 0 then
            self.lastParsedFormat = "mrt"
            return reminders
        end
    end

    return {}, private.getLocalisation("ImportParseError")
end

-- Check if a tag applies to the current player
---@param tag string Tag string (can contain multiple values separated by space)
---@return boolean True if tag applies to player
function ImportUtil:DoesTagApplyToPlayer(tag)
    if not tag or tag == "" or tag == "everyone" then
        return true
    end

    -- Get player info
    local playerName = UnitName("player")
    local playerClass, classFile = UnitClass("player")
    local playerSpecID, playerSpec, playerRole, _
    local specIndex = C_SpecializationInfo.GetSpecialization and C_SpecializationInfo.GetSpecialization()
    if specIndex then
        playerSpecID, playerSpec, _, _, playerRole = C_SpecializationInfo.GetSpecializationInfo(specIndex)
    end
    local _, subgroup
    if UnitInRaid("player") then
        _, _, subgroup, _, _, _, _, _, _, _, _, _ = GetRaidRosterInfo(UnitInRaid("player"))
    end
    local playerNickname = nil
    if CustomNames then
        playerNickname = CustomNames.Get("self")
    end

    -- Normalize role name to lowercase
    if playerRole == "TANK" then playerRole = "tank" end
    if playerRole == "HEALER" then playerRole = "healer" end
    if playerRole == "DAMAGER" then playerRole = "damager" end

    -- Split tag by spaces to allow multiple conditions
    for tagValue in tag:gmatch("[^%s]+") do
        tagValue = tagValue:gsub("^%s+", ""):gsub("%s+$", "") -- trim

        -- Check various tag types
        -- characters of other realms are saved as Name-Realm
        local fullName = playerName .. "-" .. (GetNormalizedRealmName() or "")
        if tagValue:lower() == playerName:lower() or tagValue:lower() == fullName:lower() or tagValue == "everyone" then
            return true
        end

        if playerNickname and tagValue == playerNickname then
            return true
        end

        if tagValue == playerRole then
            return true
        end

        if tagValue:lower() == classFile:lower() then
            return true
        end

        local groupTag = tonumber(tagValue:lower():match("^group(%d)$"))
        if groupTag and groupTag == subgroup then
            return true
        end

        if tagValue == "melee" and private.SpecPosition.melee and tContains(private.SpecPosition.melee, playerSpecID) then
            return true
        end

        if tagValue == "ranged" and private.SpecPosition.ranged and tContains(private.SpecPosition.ranged, playerSpecID) then
            return true
        end

        if playerSpec and tagValue:lower() == playerSpec:lower() then
            return true
        end
    end

    return false
end


-- Parse encoded format (CBOR + compression + base64)
---@param encodedText string Encoded string
---@return table array of parsed reminders
---@return table|nil rules
---@return string|nil errorMsg
function ImportUtil:ParseEncodedFormat(text)
    local reminders, rules = {}, {}

    local prefixVersion, encodedText = text:match("^!AT(%d*):(.+)$")
    prefixVersion = tonumber(prefixVersion) or 1
    if prefixVersion > EXPORT_VERSION then
        return reminders, rules, private.getLocalisation("ImportNewerVersion")
    end

    -- Decode from base64
    local success, compressed = pcall(C_EncodingUtil.DecodeBase64, encodedText)
    if not success then
        private.Debug("Failed to decode base64")
        return reminders, rules
    end

    -- Decompress
    local success, serialized = pcall(C_EncodingUtil.DecompressString, compressed)
    if not success then
        private.Debug("Failed to decompress data")
        return reminders, rules
    end

    -- Deserialize CBOR
    local success, data = pcall(C_EncodingUtil.DeserializeCBOR, serialized)
    if not success or type(data) ~= "table" then
        private.Debug("Failed to deserialize CBOR data")
        return reminders, rules
    end
    if (tonumber(data.version) or prefixVersion) > EXPORT_VERSION then
        return reminders, rules, private.getLocalisation("ImportNewerVersion")
    end

    self.lastParsedEncounterID = data.encounterID
    self.lastParsedDifficulty = private.GetDifficultyFromText(data.difficulty)
    for _, item in ipairs(type(data.rules) == "table" and data.rules or {}) do
        table.insert(rules, ImportUtil.CleanRule(item))
    end
    for _, item in ipairs(type(data.reminders) == "table" and data.reminders or {}) do
        table.insert(reminders, createReminder(item))
    end

    return reminders, rules
end

---@param reminders table array of reminder tables
---@return boolean valid
---@return string|nil validation message
function ImportUtil:ValidateReminders(reminders)
    if type(reminders) ~= "table" then
        return false, "Invalid reminders format"
    end

    if #reminders == 0 then
        return false, "No valid reminders found in import"
    end

    for i, reminder in ipairs(reminders) do
        if not reminder.CombatTime or type(reminder.CombatTime) ~= "number" then
            return false, string.format("Reminder %d: Invalid or missing combat time", i)
        end

        if reminder.CombatTime < 0 then
            return false, string.format("Reminder %d: Combat time cannot be negative", i)
        end

        if type(reminder.spellId) ~= "number" and not reminder.text then
            return false, string.format("Reminder %d: Invalid or missing spell ID", i)
        end
    end

    return true
end

---what makes two reminders the same one: stage, time, spell or text and who it is for
---@param reminder table
---@return string
ImportUtil.GetReminderKey = function(reminder)
    local spellId = reminder.spellId or 0
    local text = spellId > 0 and "" or reminder.text or reminder.name or ""
    return string.format("%s;%s;%d;%s;%s", tostring(tonumber(reminder.phase) or 1), tostring(reminder.CombatTime),
        spellId, text:lower(), (reminder.tag or "everyone"):lower())
end

-- Apply imported reminders to an encounter
---@param encounterID number encounter ID
---@param reminders table array of reminder tables
---@param mergeMode boolean if true, merge with existing; if false, replace
---@return boolean success
function ImportUtil:ApplyReminders(encounterID, difficulty, reminders, mergeMode, rules)
    if not private.db or not private.db.profile or not private.db.profile.reminders then
        return false
    end

    -- Validate before applying, an import can be boss timer rules only
    local valid, msg = self:ValidateReminders(reminders)
    if not valid and not (rules and #rules > 0 and #reminders == 0) then
        private.Debug("Validation failed: " .. tostring(msg))
        return false
    end
    if rules and #rules > 0 then
        self:ApplyTimerRules(encounterID, rules, mergeMode)
        if #reminders == 0 then return true end
    end

    local existing = mergeMode and private.GetReminders(encounterID, difficulty) or {}

    -- an imported reminder replaces the one with the same stage, time, spell or text and tag instead of doubling it
    -- doubles left by earlier imports go as well
    local stored, index = {}, {}
    for _, reminder in ipairs(existing) do
        local key = ImportUtil.GetReminderKey(reminder)
        if not index[key] then
            table.insert(stored, reminder)
            index[key] = #stored
        end
    end
    for _, reminder in ipairs(reminders) do
        local key = ImportUtil.GetReminderKey(reminder)
        if index[key] then
            stored[index[key]] = reminder
        else
            table.insert(stored, reminder)
            index[key] = #stored
        end
    end

    -- Sort reminders by time
    table.sort(stored, function(a, b)
        return (a.CombatTime or 0) < (b.CombatTime or 0)
    end)

    private.SetReminders(encounterID, difficulty, stored)
    return true
end

---a rule replaces the one that finds the same bars, all go when not merging
---@param encounterID number
---@param rules table[]
---@param mergeMode boolean
function ImportUtil:ApplyTimerRules(encounterID, rules, mergeMode)
    private.db.profile.timerRules = private.db.profile.timerRules or {}
    local stored = mergeMode and private.db.profile.timerRules[encounterID] or {}
    local keyOf = function(rule)
        local key = (rule.match or "spell") .. ";" .. tostring(rule.value or ""):lower()
        for _, difficulty in ipairs(private.Difficulties) do
            key = key .. ";" .. tostring(not rule.difficulties or rule.difficulties[difficulty] ~= false)
        end
        return key
    end
    local index = {}
    for i, rule in ipairs(stored) do
        index[keyOf(rule)] = i
    end
    for _, rule in ipairs(rules) do
        local key = keyOf(rule)
        if index[key] then
            stored[index[key]] = rule
        else
            table.insert(stored, rule)
            index[key] = #stored
        end
    end
    private.db.profile.timerRules[encounterID] = #stored > 0 and stored or nil
end

---the boss timer rules of an encounter for the exports
---@param encounterID number|nil
---@return table[]
local getRules = function(encounterID)
    return encounterID and private.db.profile.timerRules and private.db.profile.timerRules[encounterID] or {}
end

-- Format reminders for export
---@param reminders table array of reminder tables
---@param format string "encoded", "viserio", "json", or "mrt"
---@param encounterID number|nil Required for viserio format
---@param encounterName string|nil Optional for viserio format
---@return string formatted export text
function ImportUtil:ExportReminders(reminders, format, encounterID, encounterName, difficulty)
    format = format or "encoded"

    if format == "encoded" then
        return self:ExportAsEncoded(reminders, encounterID, difficulty)
    elseif format == "viserio" then
        if not encounterID then
            private.Debug("EncounterID required for Viserio export")
            return ""
        end
        return self:ExportAsViserio(reminders, encounterID, encounterName, difficulty)
    elseif format == "json" then
        return self:ExportAsJSON(reminders, encounterID, difficulty)
    elseif format == "mrt" then
        return self:ExportAsMRT(reminders)
    end

    return ""
end

-- Export as JSON
---@param reminders table
---@param encounterID number|nil
---@return string
function ImportUtil:ExportAsJSON(reminders, encounterID, difficulty)
    local export = { exportVersion = EXPORT_VERSION, difficulty = difficulty }

    if encounterID then
        export.encounterId = encounterID
    end
    local rules = getRules(encounterID)
    if #rules > 0 then
        -- flat objects: the import reads objects without anything nested
        export.rules = {}
        for _, rule in ipairs(rules) do
            local item = {
                match = rule.match or "spell",
                value = rule.value or "",
                name = rule.name,
                glow = rule.glow,
                glowWhen = rule.glowWhen,
                countdown = rule.countdown,
                TTS = rule.TTS,
                useTTS = rule.useTTS,
                useColor = rule.useColor,
                TTSTimer = rule.TTSTimer,
                sound = rule.sound,
            }
            if rule.color then
                item.colorR, item.colorG, item.colorB = rule.color.r, rule.color.g, rule.color.b
            end
            for display, shown in pairs(rule.displays or {}) do
                item["show_" .. display] = shown
            end
            for difficulty, shown in pairs(rule.difficulties or {}) do
                item["difficulty_" .. difficulty] = shown
            end
            table.insert(export.rules, item)
            -- own lanes are nested, they travel beside the flat objects with the position of their rule
            if rule.changes or rule.glowSelection then
                export.ruleLanes = export.ruleLanes or {}
                table.insert(export.ruleLanes, { rule = #export.rules, changes = rule.changes, glowSelection = rule.glowSelection })
            end
        end
    end

    export.reminders = {}

    for index, reminder in ipairs(reminders) do
        -- what the flat objects don't hold, added beside them so older versions still read the reminders
        local details = {}
        for _, key in ipairs(JSON_DETAIL_KEYS) do
            details[key] = reminder[key]
        end
        if next(details) then
            details.reminder = index
            export.reminderDetails = export.reminderDetails or {}
            table.insert(export.reminderDetails, details)
        end
        if reminder.changes then
            export.reminderLanes = export.reminderLanes or {}
            table.insert(export.reminderLanes, { reminder = index, changes = reminder.changes })
        end
        local item = {}
        for key, field in pairs(JSON_KEYS) do
            item[key] = reminder[field]
        end
        table.insert(export.reminders, item)
    end

    local quote = function(text)
        return '"' .. text:gsub('[%c"\\]', function(char)
            return (char == '"' or char == "\\") and "\\" .. char or ("\\u%04x"):format(char:byte())
        end) .. '"'
    end

    local function tableToJson(tbl, indent, isArray)
        indent = indent or 0
        local indentStr = string.rep("  ", indent)
        local nextIndentStr = string.rep("  ", indent + 1)

        -- Detect if this should be an array (check if all keys are numeric and sequential)
        local isArrayTable = false
        if not isArray then
            isArrayTable = true
            local maxKey = 0
            for k, v in pairs(tbl) do
                if type(k) ~= "number" or k < 1 or k % 1 ~= 0 then
                    isArrayTable = false
                    break
                end
                maxKey = math.max(maxKey, k)
            end
            if isArrayTable and maxKey > 0 then
                for i = 1, maxKey do
                    if tbl[i] == nil then
                        isArrayTable = false
                        break
                    end
                end
            end
        end

        if isArrayTable then
            -- Encode as JSON array
            local result = "[\n"
            for i, v in ipairs(tbl) do
                if i > 1 then result = result .. ",\n" end
                result = result .. nextIndentStr

                if type(v) == "table" then
                    result = result .. tableToJson(v, indent + 1, false)
                elseif type(v) == "string" then
                    result = result .. quote(v)
                elseif type(v) == "number" then
                    result = result .. tostring(v)
                elseif type(v) == "boolean" then
                    result = result .. (v and "true" or "false")
                else
                    result = result .. "null"
                end
            end
            result = result .. "\n" .. indentStr .. "]"
            return result
        else
            -- Encode as JSON object
            local result = "{\n"
            local first = true

            for k, v in pairs(tbl) do
                if not first then result = result .. ",\n" end
                first = false

                result = result .. nextIndentStr .. quote(tostring(k))
                result = result .. ": "

                if type(v) == "table" then
                    result = result .. tableToJson(v, indent + 1, false)
                elseif type(v) == "string" then
                    result = result .. quote(v)
                elseif type(v) == "number" then
                    result = result .. tostring(v)
                elseif type(v) == "boolean" then
                    result = result .. (v and "true" or "false")
                else
                    result = result .. "null"
                end
            end

            result = result .. "\n" .. indentStr .. "}"
            return result
        end
    end

    return tableToJson(export)
end

-- Export as MRT format
---@param reminders table
---@return string
function ImportUtil:ExportAsMRT(reminders)
    local result = ""

    for _, reminder in ipairs(reminders) do
        local timeStr = string.format("%d:%02d", math.floor(reminder.CombatTime / 60), reminder.CombatTime % 60)
        local phase = tonumber(reminder.phase) or 1
        if phase ~= 1 then
            timeStr = timeStr .. ",p" .. phase
        end
        local who = reminder.tag and reminder.tag ~= "everyone" and reminder.tag .. " " or ""
        if reminder.spellId and reminder.spellId > 0 then
            result = result .. string.format("{time:%s} %s{spell:%d}\n", timeStr, who, reminder.spellId)
        else
            result = result .. string.format("{time:%s} %s%s\n", timeStr, who, reminder.text or reminder.name or "")
        end
    end

    return result
end

-- Export as Viserio format
---@param reminders table
---@param encounterID number
---@param encounterName string|nil
---@return string
function ImportUtil:ExportAsViserio(reminders, encounterID, encounterName, difficulty)
    local result = "EncounterID:" .. tostring(encounterID)
    if difficulty then result = result .. ";Difficulty:" .. difficulty:gsub("^%l", string.upper) end

    if encounterName and encounterName ~= "" then
        result = result .. ";Name:" .. encounterName
    end

    result = result .. "\n"

    for _, reminder in ipairs(reminders) do
        local line = ""

        local phase = reminder.phase or 1
        line = line .. "ph:" .. tostring(phase) .. ";"

        line = line .. "time:" .. tostring(reminder.CombatTime) .. ";"

        if reminder.tag and reminder.tag ~= "" then
            line = line .. "tag:" .. reminder.tag .. ";"
        else
            line = line .. "tag:everyone;"
        end

        if reminder.spellId and reminder.spellId > 0 then
            line = line .. "spellid:" .. tostring(reminder.spellId) .. ";"
        end

        if reminder.text and reminder.text ~= "" then
            line = line .. "text:" .. reminder.text .. ";"
        elseif reminder.name and reminder.name ~= "" and reminder.name ~= "Unknown" and reminder.name ~= reminder.spellName then
            line = line .. "text:" .. reminder.name .. ";"
        end

        if reminder.TTS and reminder.useTTS ~= false then
            line = line .. "TTS:" .. tostring(reminder.TTS) .. ";"
        end

        if reminder.TTSTimer then
            line = line .. "TTSTimer:" .. tostring(reminder.TTSTimer) .. ";"
        end

        if reminder.countdown then
            line = line .. "countdown:" .. tostring(reminder.countdown) .. ";"
        end

        if reminder.dur then
            line = line .. "dur:" .. tostring(reminder.dur) .. ";"
        end

        if reminder.sound then
            line = line .. "sound:" .. reminder.sound .. ";"
        end

        if reminder.glowunit then
            line = line .. "glowunit:" .. reminder.glowunit .. ";"
        end

        result = result .. line .. "\n"
    end

    return result
end

-- Export as encoded format (CBOR + compression + base64)
---@param reminders table
---@param encounterID number|nil
---@return string
function ImportUtil:ExportAsEncoded(reminders, encounterID, difficulty)
    local data = {
        version = EXPORT_VERSION,
        difficulty = difficulty,
        encounterID = encounterID,
        reminders = {},
        rules = {},
    }
    for _, rule in ipairs(getRules(encounterID)) do
        local item = {}
        for _, key in ipairs(RULE_KEYS) do
            item[key] = rule[key]
        end
        table.insert(data.rules, item)
    end

    for _, reminder in ipairs(reminders) do
        local item = {}
        for _, key in ipairs(ENCODED_KEYS) do
            item[key] = reminder[key]
        end
        table.insert(data.reminders, item)
    end

    local serialized = C_EncodingUtil.SerializeCBOR(data)
    if not serialized then
        private.Debug("Failed to serialize data")
        return ""
    end

    local compressed = C_EncodingUtil.CompressString(serialized)
    if not compressed then
        private.Debug("Failed to compress data")
        return ""
    end

    local encoded = C_EncodingUtil.EncodeBase64(compressed)
    return encoded and IMPORT_PREFIX .. encoded or ""
end
