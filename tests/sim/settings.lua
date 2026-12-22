local P = T.P
local PAGES = { "General", "Timeline", "SpellIcons", "BigIcon", "TextHighlight", "Cooldown", "CooldownChanges", "Reminders",
    "Theme", "ThemeOptions", "Profiles" }
local OWN_PART = { "SpellIcons", "BigIcon", "ThemeOptions" }
local layout = P.ACTIVE_EDITMODE_LAYOUT
local SharedMedia = LibStub("LibSharedMedia-3.0")
P.db.global.bigicon_enabled[layout] = true
P.db.global.text_highlight_enabled[layout] = true
-- as the ThemeOptions page saves it, unset means the same
P.SetAnimationLevel(P.ANIMATION_LEVELS.FULL)

local refreshRows = T.upvalue(P.RefreshSettingRows, "refreshRows")
local render = T.upvalue(T.upvalue(T.upvalue(refreshRows, "rerender"), "showPage"), "render")
local getValue = T.upvalue(T.upvalue(render, "createControl"), "getValue")

---@param row table
---@return table|nil -- the entry of a row while the page shows it: { row, widget }
local getEntry = function(row)
    for _, entry in ipairs(T.upvalue(P.GetFirstSettingButton, "rendered")) do
        if entry.row == row then return entry end
    end
end

---@param row table
---@param ... any -- the new value, and whether it is checked for a dropdown of several
local change = function(row, ...)
    getEntry(row).widget.children[1]:Fire("OnValueChanged", ...)
end

---@param value any
---@return any
local copy = function(value) return type(value) == "table" and P.DeepCopy(value) or value end

---changes a row through its control and back, both have to be stored
---@param row table
local check = function(row)
    if row.kind == "Button" then return end
    local before = copy(getValue(row))
    local name = "row " .. tostring(row.name)
    if row.kind == "Checkbox" then
        change(row, not before)
        T.eq(not getValue(row), not not before, name)
        change(row, not not before)
        T.eq(not not getValue(row), not not before, name .. " back")
    elseif row.kind == "Slider" then
        local other = before == row.maxValue and row.minValue or row.maxValue
        change(row, other)
        T.eq(getValue(row), other, name)
        change(row, before)
        T.eq(getValue(row), before, name .. " back")
    elseif row.kind == "Dropdown" then
        local values = type(row.values) == "function" and row.values() or row.values
        local tried = 0
        for key in pairs(values) do
            -- two stand for all, every change draws the theme again
            if tried == 2 then break end
            if row.multiselect then
                local checked = before and before[key] or false
                tried = tried + 1
                change(row, key, not checked)
                T.eq(not getValue(row)[key], checked, name .. " " .. key)
                change(row, key, checked)
            elseif key ~= before then
                tried = tried + 1
                change(row, key)
                T.eq(getValue(row), key, name)
            end
        end
        if not row.multiselect then change(row, before) end
    elseif row.kind == "Color" then
        change(row, 0.25, 0.5, 0.75, 1)
        local color = getValue(row)
        T.eq(("%s %s %s"):format(color.r, color.g, color.b), "0.25 0.5 0.75", name)
    elseif row.kind == "Media" then
        for _, media in ipairs(SharedMedia:List(row.mediaType)) do
            if media ~= before then
                change(row, media)
                T.eq(getValue(row), media, name)
                break
            end
        end
    elseif row.kind == "Order" then
        local other = copy(before)
        other[1], other[2] = other[2], other[1]
        change(row, other)
        T.eq(table.concat(getValue(row), " "), table.concat(other, " "), name)
        change(row, before)
    elseif row.kind ~= "Heading" then
        error("no test for a " .. row.kind)
    end
end

---@param first any
---@param second any
---@param path string|nil
---@return string|nil -- where they differ, a table with nothing in it is the same as none
local difference
difference = function(first, second, path)
    if type(first) == "table" and second == nil then second = {} end
    if type(second) == "table" and first == nil then first = {} end
    if type(first) ~= "table" or type(second) ~= "table" then
        return first ~= second and path or nil
    end
    for _, keys in ipairs({ first, second }) do
        for key in pairs(keys) do
            local found = difference(first[key], second[key], (path and path .. "." or "") .. tostring(key))
            if found then return found end
        end
    end
end

T.test("every page is tested", function()
    local registered = {}
    for _, page in ipairs(T.upvalue(P.RegisterSettingsPage, "pages")) do
        T.ok(tContains(PAGES, page.key), "page " .. page.key .. " in PAGES")
        registered[page.key] = page
    end
    for _, key in ipairs(PAGES) do T.ok(registered[key], "page " .. key) end
end)

for _, key in ipairs(PAGES) do
    -- the pages with the most rows have a part of their own, "others" are the rest
    if ARGS.part == key or ARGS.part == "others" and not tContains(OWN_PART, key) then T.test("page " .. key, function()
        P.openSettings(key)
        T.step(0.3, 0.1)
        T.eq(P.GetShownSettingsPage(), key, "page")
        -- picking a profile is tested below
        if key == "Profiles" then return end
        local profile = P.DeepCopy(P.db.profile)
        local tested = {}
        local go = true
        while go do
            go = false
            -- a change can show more rows
            for _, entry in ipairs(T.upvalue(P.GetFirstSettingButton, "rendered")) do
                if not tested[entry.row] then
                    tested[entry.row] = true
                    check(entry.row)
                    T.step(0.1, 0.1)
                    go = true
                    break
                end
            end
        end
        local reset = P.GetSettingsWindow().frame.Details.ResetPage
        if reset:IsShown() and reset.onReset then
            reset:Click()
            P.GetThemeDialog().obj.accept:Fire("OnClick")
            T.step(0.3, 0.1)
            for row in pairs(tested) do
                T.ok(not row.themePath or not P.IsThemeModified(row.themePath), "reset of " .. tostring(row.name))
            end
        end
        T.eq(difference(profile, P.DeepCopy(P.db.profile)), nil, "changed and not set back")
    end) end
end
P.closeSettings()

if ARGS.part == "others" then T.test("profiles", function()
    local db = P.db
    local first = db:GetCurrentProfile()
    P.openSettings("Profiles")
    T.step(0.3, 0.1)
    ---@param name string
    ---@param event string
    ---@param value any
    ---@param asks boolean|nil
    local use = function(name, event, value, asks)
        for _, entry in ipairs(T.upvalue(P.GetFirstSettingButton, "rendered")) do
            if entry.row.name == P.getLocalisation(name) then entry.widget.children[1]:Fire(event, value) end
        end
        if asks then P.GetThemeDialog().obj.accept:Fire("OnClick") end
        T.step(0.3, 0.1)
    end
    db.profile.audioCountdownTime = 2
    use("ProfilesNew", "OnEnterPressed", "Other")
    T.eq(db:GetCurrentProfile(), "Other", "new profile")
    T.eq(db.profile.audioCountdownTime, 5, "setting of a new profile")
    use("ProfilesCopy", "OnValueChanged", first, true)
    T.eq(db.profile.audioCountdownTime, 2, "copied setting")
    use("ProfilesChoose", "OnValueChanged", first)
    T.eq(db:GetCurrentProfile(), first, "chosen profile")
    use("ProfilesDelete", "OnValueChanged", "Other", true)
    T.ok(not tContains(db:GetProfiles(), "Other"), "deleted")
    use("ProfilesReset", "OnClick", nil, true)
    T.eq(db.profile.audioCountdownTime, 5, "setting after a reset")
    P.closeSettings()
end) end

if ARGS.part == "others" then T.test("timer text", function()
    P.openSettings("Cooldown")
    T.step(0.3, 0.1)
    local media = T.find(P.GetSettingsWindow(), function(widget) return widget.type == "AtMediaPicker" end)
    local before = P.GetThemeValue("Elements.Cooldown.Font").Media
    local other = SharedMedia:List("font")[before == SharedMedia:List("font")[1] and 2 or 1]
    media:Fire("OnValueChanged", other)
    T.eq(P.GetThemeValue("Elements.Cooldown.Font").Media, other, "font")
    local color = T.find(P.GetSettingsWindow(), function(widget) return widget.type == "AtColorPicker" end)
    color:Fire("OnValueChanged", 0.25, 0.5, 0.75, 1)
    T.eq(P.GetThemeValue("Elements.Cooldown.Font").Color.g, 0.5, "color")
    P.ResetThemeModifications("Elements.Cooldown.Font")
    T.eq(P.GetThemeValue("Elements.Cooldown.Font").Media, before, "font after a reset")
    T.eq(P.HasThemeModifications(), false, "changes left")
    T.eq(next(P.GetThemeSettings().modifications[P.GetCurrentThemeKey()]), nil, "tables left")
    -- empty tables saved by older versions
    P.GetThemeSettings().modifications[P.GetCurrentThemeKey()] = { Elements = { Cooldown = {} } }
    T.eq(P.HasThemeModifications(), false, "changes in empty tables")
    P.closeSettings()
end) end

T.finish()
