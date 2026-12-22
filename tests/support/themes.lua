local keys = {}
for key, theme in pairs(T.P.Themes) do
    if not theme.Hidden then table.insert(keys, key) end
end
table.sort(keys)
for _, key in ipairs(keys) do
    print(("AT-THEME %s %s"):format(key, tostring(T.P.IsThemeAvailable(key))))
end
T.test("lists the themes", function() T.ok(#keys > 0, "themes") end)
T.finish()
