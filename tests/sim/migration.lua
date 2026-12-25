-- settings saved by old versions
local P = T.P
local profile, global = P.db.profile, P.db.global

---@param value any
---@param other any
---@return boolean
local isSame
isSame = function(value, other)
    if type(value) ~= "table" or type(other) ~= "table" then return value == other end
    for key, item in pairs(value) do if not isSame(item, other[key]) then return false end end
    for key in pairs(other) do if value[key] == nil then return false end end
    return true
end

T.test("layout frames move out of the profile", function()
    local keys = { "timeline_frame", "bigicon_frame", "text_highlight_frame" }
    for _, key in ipairs(keys) do
        global[key] = global[key] or {}
        global[key].Placed = { x = 5 }
        profile[key] = { Placed = { x = 77 }, New = { x = 77 } }
    end
    P.modernize()
    for _, key in ipairs(keys) do
        T.eq(rawget(profile, key), nil, key .. " in the profile")
        T.eq(global[key].New.x, 77, key .. " of a layout without a position")
        T.eq(global[key].Placed.x, 5, key .. " of a layout that has one")
        global[key].New, global[key].Placed = nil, nil
    end
end)

T.test("changed looks become changes of the theme", function()
    P.GetThemeSettings().migrated = nil
    profile.icon_settings.size = 60
    profile.big_icon_settings.size = 100
    P.modernize()
    P.ApplyTheme(P.DEFAULT_THEME, true)
    T.eq(P.GetThemeValue("Elements.SpellIcon.Size"), 60, "size of the spell icons")
    T.eq(P.IsThemeModified("Elements.SpellIcon.Size"), true, "changed")
    T.eq(P.IsThemeModified("Elements.BigIcon.Size"), false, "an old default counts as changed")
end)

T.test("old border and tooltip settings", function()
    local icons = profile.icon_settings
    icons.border, icons.dispellBorders = nil, false
    icons.useTooltip, icons.enableTooltip = nil, true
    P.modernize()
    T.eq(icons.border, P.IconBorderSettings.none, "border")
    T.eq(icons.useTooltip, Enum.EncounterEventsTooltipAnchor.Default, "tooltip")
end)

T.test("a second time changes nothing", function()
    P.modernize()
    local before = { profile = P.DeepCopy(profile), global = P.DeepCopy(global) }
    P.modernize()
    T.ok(isSame(before.profile, P.DeepCopy(profile)), "same profile")
    T.ok(isSame(before.global, P.DeepCopy(global)), "same global settings")
end)

T.finish()
