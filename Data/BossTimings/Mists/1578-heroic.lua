-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1578] = private.BossTimings[1578] or {}
private.BossTimings[1578]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 4,
["captureDigest"] = "1229565974de564dcf07920401dab1af41997720d898403d556a15920961ac63",
["stages"] = {
[1] = {
["duration"] = 218.927,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 70235,
["spellId"] = 139841,
["name"] = "Arctic Freeze",
["occurrence"] = 1,
["time"] = 7.287,
["minTime"] = 6.048,
["maxTime"] = 7.657,
["sampleCount"] = 25
},
{
["npcId"] = 70247,
["spellId"] = 139838,
["name"] = "Rot Armor",
["occurrence"] = 1,
["time"] = 7.288,
["minTime"] = 6.048,
["maxTime"] = 7.655,
["sampleCount"] = 25
},
{
["npcId"] = 70212,
["spellId"] = 139822,
["name"] = "Cinders",
["occurrence"] = 1,
["time"] = 14.482,
["minTime"] = 14.309,
["maxTime"] = 14.539,
["sampleCount"] = 13
},
{
["npcId"] = 70247,
["spellId"] = 139838,
["name"] = "Rot Armor",
["occurrence"] = 2,
["time"] = 120.607,
["minTime"] = 115.501,
["maxTime"] = 120.885,
["sampleCount"] = 5
},
{
["npcId"] = 70235,
["spellId"] = 139841,
["name"] = "Arctic Freeze",
["occurrence"] = 2,
["time"] = 134.9735,
["minTime"] = 115.522,
["maxTime"] = 154.425,
["sampleCount"] = 2
},
{
["npcId"] = 70247,
["spellId"] = 139838,
["name"] = "Rot Armor",
["occurrence"] = 3,
["time"] = 154.424,
["minTime"] = 154.424,
["maxTime"] = 154.424,
["sampleCount"] = 1
},
{
["npcId"] = 70248,
["spellId"] = 139991,
["name"] = "Diffusion",
["occurrence"] = 1,
["time"] = 187.1115,
["minTime"] = 186.932,
["maxTime"] = 187.291,
["sampleCount"] = 2
}
}
}
},
["collectionFingerprint"] = "3610a07f41af047d2c4c97aede8a3415b320648f3b51cf2cb38a2b165c2fcaea",
["hotfix"] = {

}
} end
