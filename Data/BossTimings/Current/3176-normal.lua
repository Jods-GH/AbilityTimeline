-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3176] = private.BossTimings[3176] or {}
private.BossTimings[3176]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 27,
["partition"] = 3,
["captureDigest"] = "93e50b266b760bc02975dbfc9afdafca910aa64fea62979b149b7b29eb66eb52",
["stages"] = {
[1] = {
["duration"] = 67.715,
["sourcePhaseID"] = 1,
["sampleCount"] = 27,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 240435,
["spellId"] = 1249251,
["name"] = "Dark Upheaval",
["occurrence"] = 1,
["time"] = 6.502,
["minTime"] = 6.447,
["maxTime"] = 6.557,
["sampleCount"] = 27
},
{
["npcId"] = 240435,
["spellId"] = 1262776,
["name"] = "Shadow's Advance",
["occurrence"] = 1,
["time"] = 15.008,
["minTime"] = 14.924,
["maxTime"] = 15.075,
["sampleCount"] = 27
},
{
["npcId"] = 240435,
["spellId"] = 1249265,
["name"] = "Umbral Collapse",
["occurrence"] = 1,
["time"] = 20.007,
["minTime"] = 19.897,
["maxTime"] = 20.028,
["sampleCount"] = 27
},
{
["npcId"] = 240435,
["spellId"] = 1249266,
["name"] = "Umbral Collapse",
["occurrence"] = 1,
["time"] = 25.515,
["minTime"] = 25.445,
["maxTime"] = 25.546,
["sampleCount"] = 27
},
{
["npcId"] = 240435,
["spellId"] = 1260206,
["name"] = "Umbral Collapse",
["occurrence"] = 1,
["time"] = 33.0185,
["minTime"] = 32.949,
["maxTime"] = 33.053,
["sampleCount"] = 26
},
{
["npcId"] = 240435,
["spellId"] = 1249251,
["name"] = "Dark Upheaval",
["occurrence"] = 2,
["time"] = 42.505,
["minTime"] = 42.439,
["maxTime"] = 42.557,
["sampleCount"] = 25
},
{
["npcId"] = 240435,
["spellId"] = 1260712,
["name"] = "Oblivion's Wrath",
["occurrence"] = 1,
["time"] = 51.005,
["minTime"] = 50.962,
["maxTime"] = 51.041,
["sampleCount"] = 22
}
}
}
},
["collectionFingerprint"] = "31e1abd0e5995b939bb7f0176f060bab35ad0dacdbadc3fe44e333b19912ef38",
["hotfix"] = {

}
} end
