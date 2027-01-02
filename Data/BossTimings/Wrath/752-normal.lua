-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[752] = private.BossTimings[752] or {}
private.BossTimings[752]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "00487506646d76d7145abe2d4d9f3235cd60bd84987061cd9cc929bcad6e83c0",
["stages"] = {
[1] = {
["duration"] = 42.576,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 32865,
["spellId"] = 62131,
["name"] = "Chain Lightning",
["occurrence"] = 1,
["time"] = 13.496,
["minTime"] = 13.392,
["maxTime"] = 13.884,
["sampleCount"] = 25
},
{
["npcId"] = 32865,
["spellId"] = 62130,
["name"] = "Unbalancing Strike",
["occurrence"] = 1,
["time"] = 17.142,
["minTime"] = 15.118,
["maxTime"] = 18.382,
["sampleCount"] = 25
},
{
["npcId"] = 32865,
["spellId"] = 62466,
["name"] = "Lightning Charge",
["occurrence"] = 1,
["time"] = 22.392,
["minTime"] = 22.181,
["maxTime"] = 22.474,
["sampleCount"] = 25
},
{
["npcId"] = 32865,
["spellId"] = 62279,
["name"] = "Lightning Charge",
["occurrence"] = 1,
["time"] = 24.595,
["minTime"] = 24.212,
["maxTime"] = 24.746,
["sampleCount"] = 25
},
{
["npcId"] = 32865,
["spellId"] = 62131,
["name"] = "Chain Lightning",
["occurrence"] = 2,
["time"] = 26.47,
["minTime"] = 26.334,
["maxTime"] = 26.874,
["sampleCount"] = 25
},
{
["npcId"] = 32865,
["spellId"] = 62466,
["name"] = "Lightning Charge",
["occurrence"] = 2,
["time"] = 38.383,
["minTime"] = 38.177,
["maxTime"] = 38.421,
["sampleCount"] = 15
},
{
["npcId"] = 32865,
["spellId"] = 62279,
["name"] = "Lightning Charge",
["occurrence"] = 2,
["time"] = 40.508,
["minTime"] = 40.368,
["maxTime"] = 40.819,
["sampleCount"] = 5
},
{
["npcId"] = 32865,
["spellId"] = 62131,
["name"] = "Chain Lightning",
["occurrence"] = 3,
["time"] = 41.032,
["minTime"] = 40.878,
["maxTime"] = 41.325,
["sampleCount"] = 5
}
}
}
},
["collectionFingerprint"] = "9d981d70204c45092e8fdecfd8929b4695c2158e297658a3d514347213a2cf75",
["hotfix"] = {

}
} end
