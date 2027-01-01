-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[750] = private.BossTimings[750] or {}
private.BossTimings[750]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "all-enemies",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "8c45ad8321b10da09f078c6b9e18f191c9ab1462d19ce16d65699fe7237c292e",
["stages"] = {
[1] = {
["duration"] = 44.242,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 34014,
["spellId"] = 64666,
["name"] = "Savage Pounce",
["occurrence"] = 4,
["time"] = 0.009,
["minTime"] = 0.009,
["maxTime"] = 0.009,
["sampleCount"] = 1
},
{
["npcId"] = 34014,
["spellId"] = 64666,
["name"] = "Savage Pounce",
["occurrence"] = 1,
["time"] = 0.336,
["minTime"] = 0.001,
["maxTime"] = 15.631,
["sampleCount"] = 18
},
{
["npcId"] = 34014,
["spellId"] = 64666,
["name"] = "Savage Pounce",
["occurrence"] = 3,
["time"] = 1.23,
["minTime"] = 0.003,
["maxTime"] = 27.38,
["sampleCount"] = 8
},
{
["npcId"] = 34014,
["spellId"] = 64666,
["name"] = "Savage Pounce",
["occurrence"] = 2,
["time"] = 1.414,
["minTime"] = 0.002,
["maxTime"] = 18.908,
["sampleCount"] = 13
},
{
["npcId"] = 34014,
["spellId"] = 64667,
["name"] = "Rip Flesh",
["occurrence"] = 2,
["time"] = 6.3495,
["minTime"] = 4.98,
["maxTime"] = 22.72,
["sampleCount"] = 12
},
{
["npcId"] = 34014,
["spellId"] = 64667,
["name"] = "Rip Flesh",
["occurrence"] = 1,
["time"] = 6.388,
["minTime"] = 4.979,
["maxTime"] = 16.27,
["sampleCount"] = 23
},
{
["npcId"] = 34014,
["spellId"] = 64667,
["name"] = "Rip Flesh",
["occurrence"] = 3,
["time"] = 6.523,
["minTime"] = 6.405,
["maxTime"] = 28.788,
["sampleCount"] = 3
},
{
["npcId"] = 33515,
["spellId"] = 64386,
["name"] = "Terrifying Screech",
["occurrence"] = 1,
["time"] = 42.448,
["minTime"] = 42.253,
["maxTime"] = 42.528,
["sampleCount"] = 7
}
}
}
},
["collectionFingerprint"] = "b2ed8ba7e9272e3581ef69463aed5b096fbb7fbc4931b9598b7b196046d0d68b",
["hotfix"] = {

}
} end
