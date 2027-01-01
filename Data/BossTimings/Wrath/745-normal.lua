-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[745] = private.BossTimings[745] or {}
private.BossTimings[745]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "a1b94deebb92c027ebbcd3642ab9324c03233186a9cfbf74028371580acd7d70",
["stages"] = {
[1] = {
["duration"] = 44.663,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 33118,
["spellId"] = 62488,
["name"] = "Activate Construct",
["occurrence"] = 1,
["time"] = 12.516,
["minTime"] = 11.009,
["maxTime"] = 18.911,
["sampleCount"] = 25
},
{
["npcId"] = 33118,
["spellId"] = 63474,
["name"] = "Scorch",
["occurrence"] = 1,
["time"] = 14.493,
["minTime"] = 10.849,
["maxTime"] = 16.456,
["sampleCount"] = 25
},
{
["npcId"] = 33118,
["spellId"] = 63472,
["name"] = "Flame Jets",
["occurrence"] = 1,
["time"] = 26.665,
["minTime"] = 23.476,
["maxTime"] = 28.509,
["sampleCount"] = 25
},
{
["npcId"] = 33118,
["spellId"] = 63474,
["name"] = "Scorch",
["occurrence"] = 2,
["time"] = 35.681,
["minTime"] = 31.984,
["maxTime"] = 39.081,
["sampleCount"] = 16
}
}
}
},
["collectionFingerprint"] = "fc06babe483e93f93795d9018c7a788d3be50fe37cd083afd2ee3e38225d68c3",
["hotfix"] = {

}
} end
