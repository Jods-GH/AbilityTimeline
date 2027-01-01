-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1434] = private.BossTimings[1434] or {}
private.BossTimings[1434]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "5d6241c3c44a49e7e9b4afbbf6df04791c45b7208d202f24d90e5a66759fa3b2",
["stages"] = {
[1] = {
["duration"] = 75.971,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 1,
["time"] = 20.882,
["minTime"] = 20.628,
["maxTime"] = 21.066,
["sampleCount"] = 25
},
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 2,
["time"] = 41.933,
["minTime"] = 41.62,
["maxTime"] = 43.654,
["sampleCount"] = 25
},
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 3,
["time"] = 64.469,
["minTime"] = 63.015,
["maxTime"] = 64.747,
["sampleCount"] = 21
},
{
["npcId"] = 60143,
["spellId"] = 116272,
["name"] = "Banishment",
["occurrence"] = 1,
["time"] = 71.0255,
["minTime"] = 70.713,
["maxTime"] = 71.247,
["sampleCount"] = 18
}
}
},
[2] = {
["duration"] = 34.917,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 60143,
["spellId"] = 117752,
["name"] = "Frenzy",
["occurrence"] = 1,
["time"] = 0,
["minTime"] = 0,
["maxTime"] = 0.001,
["sampleCount"] = 25
}
}
}
},
["collectionFingerprint"] = "c8582655ec083e424e4262c8583427d06e47cd4b7f2e48a00f45cd75e36e3154",
["hotfix"] = {

}
} end
