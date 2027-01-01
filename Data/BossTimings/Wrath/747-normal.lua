-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[747] = private.BossTimings[747] or {}
private.BossTimings[747]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "1be810efd7eb9feaf34c3caf3ceda14f05df8e50689ac1ca7298de97c8543133",
["stages"] = {
[1] = {
["duration"] = 128.074,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 33293,
["spellId"] = 64193,
["name"] = "Heartbreak",
["occurrence"] = 1,
["time"] = 31.083,
["minTime"] = 27.321,
["maxTime"] = 33.205,
["sampleCount"] = 25
},
{
["npcId"] = 33293,
["spellId"] = 62776,
["name"] = "Tympanic Tantrum",
["occurrence"] = 1,
["time"] = 38.912,
["minTime"] = 34.151,
["maxTime"] = 45.325,
["sampleCount"] = 25
},
{
["npcId"] = 33293,
["spellId"] = 62776,
["name"] = "Tympanic Tantrum",
["occurrence"] = 2,
["time"] = 107.8105,
["minTime"] = 101.983,
["maxTime"] = 126.477,
["sampleCount"] = 22
}
}
}
},
["collectionFingerprint"] = "b68dc309d20feed09d054b1ae81ec9dfdb3082887d59268e6d3762da358a73f0",
["hotfix"] = {

}
} end
