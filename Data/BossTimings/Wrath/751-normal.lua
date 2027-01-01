-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[751] = private.BossTimings[751] or {}
private.BossTimings[751]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 9,
["captureDigest"] = "2b5cd4f2a0fd7069f2a66ec4df7737e8fd05caabacf761c17ab60313ce975254",
["stages"] = {
[1] = {
["duration"] = 51.833,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 32845,
["spellId"] = 62038,
["name"] = "Biting Cold",
["occurrence"] = 1,
["time"] = 0.027,
["minTime"] = 0.002,
["maxTime"] = 0.079,
["sampleCount"] = 23
},
{
["npcId"] = 32845,
["spellId"] = 61968,
["name"] = "Flash Freeze",
["occurrence"] = 1,
["time"] = 10.679,
["minTime"] = 10.679,
["maxTime"] = 10.679,
["sampleCount"] = 1
},
{
["npcId"] = 32845,
["spellId"] = 62469,
["name"] = "Freeze",
["occurrence"] = 1,
["time"] = 21.356,
["minTime"] = 11.531,
["maxTime"] = 37.61,
["sampleCount"] = 25
},
{
["npcId"] = 32845,
["spellId"] = 62469,
["name"] = "Freeze",
["occurrence"] = 2,
["time"] = 37.324,
["minTime"] = 19.078,
["maxTime"] = 47.235,
["sampleCount"] = 19
},
{
["npcId"] = 32845,
["spellId"] = 63512,
["name"] = "Frozen Blows",
["occurrence"] = 1,
["time"] = 43.459,
["minTime"] = 20.738,
["maxTime"] = 45.637,
["sampleCount"] = 5
},
{
["npcId"] = 32845,
["spellId"] = 62469,
["name"] = "Freeze",
["occurrence"] = 3,
["time"] = 43.861,
["minTime"] = 43.861,
["maxTime"] = 43.861,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "6bbfdaedbdcad7bcf6e5cc859bee0a7ac81f917be37e616b4854adf050945d61",
["hotfix"] = {

}
} end
