-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1498] = private.BossTimings[1498] or {}
private.BossTimings[1498]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "3f2e19c52bd1328eb9d7ab6d4c29794894fa90502eb8f4198d4eb4b31ddf34d5",
["stages"] = {
[1] = {
["duration"] = 69.098,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 62397,
["spellId"] = 121896,
["name"] = "Whirling Blade",
["occurrence"] = 1,
["time"] = 38.743,
["minTime"] = 38.3,
["maxTime"] = 39.137,
["sampleCount"] = 17
},
{
["npcId"] = 62397,
["spellId"] = 131813,
["name"] = "Wind Bomb",
["occurrence"] = 1,
["time"] = 39.108,
["minTime"] = 29.125,
["maxTime"] = 50.188,
["sampleCount"] = 25
},
{
["npcId"] = 62397,
["spellId"] = 131813,
["name"] = "Wind Bomb",
["occurrence"] = 2,
["time"] = 55.145,
["minTime"] = 45.327,
["maxTime"] = 66.338,
["sampleCount"] = 25
},
{
["npcId"] = 62397,
["spellId"] = 122406,
["name"] = "Rain of Blades",
["occurrence"] = 1,
["time"] = 57.791,
["minTime"] = 53.619,
["maxTime"] = 61.214,
["sampleCount"] = 7
}
}
}
},
["collectionFingerprint"] = "a0138b2dd387f1a64b7113927f4b79366865b1c123e2005e63444a9e6a407d1b",
["hotfix"] = {

}
} end
