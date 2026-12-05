-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[601] = private.BossTimings[601] or {}
private.BossTimings[601]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 3,
["captureDigest"] = "7a2e1a07f3dd6ba94fe300550adc7ae3e6dc7dd5eb078bb4e0b53c9b82ddef53",
["stages"] = {
[1] = {
["duration"] = 68.426,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 22887,
["spellId"] = 39837,
["name"] = "Impaling Spine",
["occurrence"] = 1,
["time"] = 20.984,
["minTime"] = 19.335,
["maxTime"] = 41.642,
["medianTime"] = 20.984,
["sampleCount"] = 10
},
{
["npcId"] = 22887,
["spellId"] = 39837,
["name"] = "Impaling Spine",
["occurrence"] = 2,
["time"] = 43.655,
["minTime"] = 40.25,
["maxTime"] = 48.472,
["medianTime"] = 43.655,
["sampleCount"] = 9
},
{
["npcId"] = 22887,
["spellId"] = 39872,
["name"] = "Tidal Shield",
["occurrence"] = 1,
["time"] = 57.973,
["minTime"] = 56.55,
["maxTime"] = 59.778,
["medianTime"] = 57.973,
["sampleCount"] = 8
},
{
["npcId"] = 22887,
["spellId"] = 39878,
["name"] = "Tidal Burst",
["occurrence"] = 1,
["time"] = 59.4105,
["minTime"] = 58.018,
["maxTime"] = 62.467,
["medianTime"] = 59.4105,
["sampleCount"] = 8
}
}
}
},
["collectionFingerprint"] = "e8b137a37842372de1c923065792d74549744849b433e86de7da2c0d732669b4",
["hotfix"] = {

}
}
