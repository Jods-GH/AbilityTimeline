-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1434] = private.BossTimings[1434] or {}
private.BossTimings[1434]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "b223138ea5ba9eaf3434bc5d0dd3a95ac3d8337b18496e5084867609cdc18e6e",
["stages"] = {
[1] = {
["duration"] = 106.417,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 1,
["time"] = 20.909,
["minTime"] = 20.618,
["maxTime"] = 21.188,
["sampleCount"] = 25
},
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 2,
["time"] = 41.8835,
["minTime"] = 41.688,
["maxTime"] = 42.297,
["sampleCount"] = 24
},
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 3,
["time"] = 64.408,
["minTime"] = 62.707,
["maxTime"] = 64.825,
["sampleCount"] = 24
},
{
["npcId"] = 60143,
["spellId"] = 116272,
["name"] = "Banishment",
["occurrence"] = 1,
["time"] = 66.165,
["minTime"] = 65.927,
["maxTime"] = 70.881,
["sampleCount"] = 24
},
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 4,
["time"] = 85.452,
["minTime"] = 83.754,
["maxTime"] = 85.809,
["sampleCount"] = 18
},
{
["npcId"] = 60143,
["spellId"] = 116174,
["name"] = "Summon Spirit Totem",
["occurrence"] = 5,
["time"] = 106.417,
["minTime"] = 106.417,
["maxTime"] = 106.417,
["sampleCount"] = 1
}
}
},
[2] = {
["duration"] = 31.419,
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
["collectionFingerprint"] = "811ddde58b83d336c068d933a7f58e7857d0b00c9933aa2a8db27855138518e2",
["hotfix"] = {

}
} end
