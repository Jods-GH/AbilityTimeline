"""Compile changed Lua with Lua 5.1 and exercise the real replay module offline."""
from pathlib import Path
import sys
import unittest
from lupa.lua51 import LuaRuntime

ROOT = Path(__file__).resolve().parents[2]


class ReplayTests(unittest.TestCase):
    def runtime(self):
        lua = LuaRuntime()
        lua.execute('''
            now, scheduled, events = 0, {}, {}
            function GetTime() return now end
            function wipe(t) for k in pairs(t) do t[k] = nil end end
            function LibStub() return {} end
            C_Spell = { GetSpellInfo = function(id) return { name = "Spell " .. id, iconID = 123 } end }
            C_Timer = { NewTimer = function(delay, callback)
                local timer = { at = now + delay, callback = callback }
                function timer:Cancel() self.cancelled = true end
                table.insert(scheduled, timer)
                return timer
            end }
            function advance(target)
                while true do
                    local nextTimer
                    for _, timer in ipairs(scheduled) do
                        if not timer.cancelled and timer.at <= target and (not nextTimer or timer.at < nextTimer.at) then
                            nextTimer = timer
                        end
                    end
                    if not nextTimer then break end
                    now = nextTimer.at
                    nextTimer.cancelled = true
                    nextTimer.callback()
                end
                now = target
            end
            reminders = {}
            app = {
                db = { profile = { editor = { difficulty = "mythic" } } },
                GetReminders = function(id, difficulty) return reminders[difficulty] or {} end,
                ImportUtil = { DoesTagApplyToPlayer = function() return true end },
                manager = { SOURCES = { Reminder = "Reminder", BossReplay = "BossReplay" } },
                BossTimings = { [3445] = { mythic = { stages = {
                    [1] = { duration = 60, casts = {
                        { time = 10, spellId = 123, name = "First" },
                        { time = 50, spellId = 456, name = "Second" },
                    } },
                    [2] = { duration = 20, casts = { { time = 5, spellId = 789, name = "Third" } } },
                } } } },
            }
            function app.manager.addEvent(info) table.insert(events, info) end
            function app.manager.removeAllEvents(source)
                for i = #events, 1, -1 do if events[i].source == source then table.remove(events, i) end end
            end
        ''')
        for path in ["Util/BossTimings.lua", "Plugins/Reminders.lua"]:
            lua.execute('assert(loadstring(...))("AbilityTimeline", app)', (ROOT / path).read_text(encoding="utf-8"))
        return lua

    def test_lua51_syntax(self):
        lua = LuaRuntime()
        for path in ["Util/BossTimings.lua", "Data/BossTimings/Retail.lua", "Plugins/Reminders.lua",
                     "Templates/AtTimingsEditorDataFrame.lua", "Manager.lua", "Locales/enUS.lua"]:
            with self.subTest(path=path):
                lua.execute("assert(loadstring(...))", (ROOT / path).read_text(encoding="utf-8"))

    def test_boss_only_replay_uses_stage_durations_and_speed(self):
        lua = self.runtime()
        lua.execute('''
            assert(app.startReminderReplay(3445, { speed = 2 }))
            assert(#events == 1 and events[1].source == "BossReplay")
            assert(events[1].spellID == 123 and events[1].timeScale == 2)
            advance(10)
            assert(#events == 2 and events[2].spellID == 456)
            assert(events[2].duration == 30)
            advance(29)
            assert(select(2, app.GetReminderReplayState()) == 1)
            advance(30)
            assert(select(2, app.GetReminderReplayState()) == 2)
            assert(#events == 1 and events[1].spellID == 789)
            advance(40)
            assert(not app.GetReminderReplayState() and #events == 0)
        ''')

    def test_boss_filter_hides_casts_without_changing_stages_or_reminders(self):
        lua = self.runtime()
        lua.execute(''' 
            reminders.mythic = { { CombatTime = 15, phase = 1, spellId = 123 } }
            assert(app.startReminderReplay(3445, { hiddenBossSpells = { [123] = true, [789] = true } }))
            assert(#events == 1 and events[1].source == "Reminder")
            advance(20)
            assert(#events == 2 and events[2].spellID == 456)
            advance(60)
            assert(select(2, app.GetReminderReplayState()) == 2 and #events == 0)
            advance(80)
            assert(not app.GetReminderReplayState())
            assert(#app.BossTimings[3445].mythic.stages[1].casts == 2)
            assert(#reminders.mythic == 1)
        ''')

    def test_stop_cancels_future_casts_and_preserves_live_events(self):
        lua = self.runtime()
        lua.execute('''
            table.insert(events, { source = "BigWigs" })
            app.startReminderReplay(3445)
            app.stopReminderReplay()
            advance(100)
            assert(#events == 1 and events[1].source == "BigWigs")
        ''')

    def test_real_encounter_stops_replay(self):
        lua = self.runtime()
        lua.execute('''
            app.startReminderReplay(3445)
            app.createReminders(3445, "mythic")
            assert(not app.GetReminderReplayState())
            assert(not app.startReminderReplay(3445))
            advance(100)
            assert(#events == 0)
        ''')

    def test_difficulty_does_not_fall_back_to_boss_data(self):
        lua = self.runtime()
        lua.execute('''
            assert(not app.startReminderReplay(3445, { difficulty = "heroic" }))
            assert(not app.GetBossTimings(3445, "heroic"))
            assert(not app.startReminderReplay(1))
        ''')

    def test_boss_timings_are_built_once_when_first_read(self):
        lua = self.runtime()
        lua.execute('''
            local plain, runs = app.BossTimings[3445].mythic, 0
            assert(app.GetBossTimings(3445, "mythic") == plain)
            app.BossTimings[3445].heroic = function()
                runs = runs + 1
                return { stages = {} }
            end
            local timings = app.GetBossTimings(3445, "heroic")
            assert(type(timings.stages) == "table")
            assert(app.GetBossTimings(3445, "heroic") == timings and runs == 1)
        ''')

    def test_published_boss_timings_load(self):
        for path in sorted((ROOT / "Data/BossTimings").glob("*/*.lua")):
            encounter, difficulty = path.stem.split("-")
            with self.subTest(path=path.name):
                lua = LuaRuntime()
                lua.execute("app = {}")
                for source in [path, ROOT / "Util/BossTimings.lua"]:
                    lua.execute('assert(loadstring(...))("AbilityTimeline", app)', source.read_text(encoding="utf-8"))
                lua.execute('''
                    local encounter, difficulty = ...
                    assert(type(app.BossTimings[encounter][difficulty]) == "function")
                    assert(app.GetBossTimings(encounter, difficulty).stages[1].casts)
                ''', int(encounter), difficulty)

    def test_existing_reminder_replay_preserved(self):
        lua = self.runtime()
        lua.execute('''
            reminders.heroic = { { CombatTime = 10, phase = 1, spellId = 123 } }
            assert(app.startReminderReplay(3445, { difficulty = "heroic" }))
            assert(#events == 1 and events[1].source == "Reminder")
            advance(11)
            assert(app.GetReminderReplayState())
            advance(12)
            assert(not app.GetReminderReplayState())
            assert(#reminders.heroic == 1 and reminders.heroic[1].CombatTime == 10)
        ''')

    def test_editor_stages_and_extent_include_reference_data(self):
        lua = self.runtime()
        lua.execute('''
            local ace = { RegisterWidgetType = function(_, _, constructor) editorConstructor = constructor end }
            function LibStub(name) if name == "AceGUI-3.0" then return ace else return {} end end
            C_AddOns = { IsAddOnLoaded = function() return false end }
            app.getLocalisation = function(key) return key end
            function findHelper(fn, wanted, seen)
                seen = seen or {}
                if seen[fn] then return end
                seen[fn] = true
                local i = 1
                while true do
                    local name, value = debug.getupvalue(fn, i)
                    if not name then return end
                    if name == wanted then return value end
                    if type(value) == "function" then
                        local found = findHelper(value, wanted, seen)
                        if found then return found end
                    end
                    i = i + 1
                end
            end
        ''')
        lua.execute('assert(loadstring(...))("AbilityTimeline", app)',
                    (ROOT / "Templates/AtTimingsEditorDataFrame.lua").read_text(encoding="utf-8"))
        lua.execute('''
            local stages = assert(findHelper(editorConstructor, "getStages"))
            local length = assert(findHelper(editorConstructor, "getLength"))
            local editor = { stage = 1, reminders = {}, extraStages = {}, length = 60,
                bossTimings = { stages = { [1] = { duration = 100, casts = { { maxTime = 130 } } },
                                          [2] = { duration = 20, casts = {} } } } }
            local result = stages(editor)
            assert(#result == 2 and result[1] == 1 and result[2] == 2)
            assert(length(editor) == 160)
            assert(#editor.reminders == 0 and not next(editor.extraStages))
            local filter = assert(findHelper(editorConstructor, "refreshBossFilter"))
            local selections = {}
            editor.bossTimings.stages[1].casts = { { spellId = 123, name = "English" } }
            editor.bossTimings.stages[2].casts = { { spellId = 123, name = "English" }, { spellId = 456, name = "Other" } }
            editor.hiddenBossSpells = { [123] = true }
            editor.bossFilter = {
                SetList = function(_, list, order) assert(#order == 4 and list[123] == "Spell 123") end,
                SetItemValue = function(_, id, value) selections[id] = value end,
                SetDisabled = function(_, disabled) assert(not disabled) end,
            }
            filter(editor)
            assert(selections[123] == false and selections[456] == true)
            assert(#editor.bossTimings.stages[1].casts == 1)
        ''')

    def encounters(self, edition):
        lua = LuaRuntime()
        lua.execute('''
            function tContains(t, value)
                for _, v in pairs(t) do if v == value then return true end end
                return false
            end
            function strtrim(text) return (text:gsub("^%s*(.-)%s*$", "%1")) end
            info = {}
            function GetDifficultyInfo() return unpack(info) end
            app = { db = { profile = { reminders = {}, difficultyReminders = {} } } }
        ''')
        for path in [f"Data/Encounters/{edition}.lua", "Util/Encounters.lua"]:
            lua.execute('assert(loadstring(...))("AbilityTimeline", app)', (ROOT / path).read_text(encoding="utf-8"))
        return lua

    def test_difficulties_of_the_game_type(self):
        for edition in ("Retail", "Forever", "Mists", "Wrath", "TBC", "Vanilla"):
            with self.subTest(edition=edition):
                lua = self.encounters(edition)
                highest = lua.eval('app.Difficulties[#app.Difficulties]')
                self.assertEqual(lua.eval('app.GetAvailableDifficulty("mythic")'), highest)
                self.assertEqual(lua.eval('app.GetAvailableDifficulty("normal")'), "normal")
                lua.execute('info = { "Raid", "raid", true, false, false, false }')
                self.assertEqual(lua.eval('app.GetDifficultyKey(9)'), "normal" if highest == "normal" else "heroic")
                lua.execute('info = { "Challenge", "party", true, true, false, false }')
                self.assertEqual(lua.eval('app.GetDifficultyKey(8)'), highest)

    def test_fetcher_reads_difficulties_from_the_names(self):
        sys.path.insert(0, str(ROOT / ".github/Scripts"))
        from encounterFetcher import difficulties_of
        names = {"1": "Normal", "5": "10 Player (Heroic)", "8": "Challenge Mode", "9": "40 Player", "16": "Mythic"}
        rows = [{"MapID": "1", "DifficultyID": "9"}, {"MapID": "2", "DifficultyID": "8"},
                {"MapID": "2", "DifficultyID": "5"}, {"MapID": "3", "DifficultyID": "16"},
                {"MapID": "1", "DifficultyID": "0"}]
        self.assertEqual(difficulties_of(rows, names, {1}), ["normal"])
        self.assertEqual(difficulties_of(rows, names, {1, 2}), ["normal", "heroic"])
        self.assertEqual(difficulties_of(rows, names, {1, 2, 3}), ["normal", "heroic", "mythic"])
        self.assertEqual(difficulties_of([], names, {1}), [])

    def test_reminders_of_missing_difficulties_stay_reachable(self):
        lua = self.encounters("Vanilla")
        lua.execute('''
            local stored = app.db.profile.difficultyReminders
            stored[1] = { heroic = {}, mythic = { { spellId = 1 } } }
            assert(app.GetReminders(1, "normal")[1].spellId == 1 and app.HasReminders(1))
            app.SetReminders(1, "normal", {})
            assert(#app.GetReminders(1, "normal") == 0 and not app.HasReminders(1))
            assert(#stored[1].mythic == 1)
        ''')
        lua = self.encounters("Retail")
        lua.execute('''
            app.db.profile.difficultyReminders[1] = { mythic = { { spellId = 1 } } }
            assert(#app.GetReminders(1, "normal") == 0 and #app.GetReminders(1, "heroic") == 0)
        ''')


if __name__ == "__main__":
    unittest.main()
