-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3182] = private.BossTimings[3182] or {}
private.BossTimings[3182]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 3,
["captureDigest"] = "c1f72de43ac393c14f8e0fa70b4139e2d98fb6547eb2a6395aaacc2f1bdd5fcc",
["stages"] = {
[1] = {
["duration"] = 42.018,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 240387,
["spellId"] = 1242515,
["name"] = "Voidlight Convergence",
["occurrence"] = 1,
["time"] = 1.096,
["minTime"] = 0.803,
["maxTime"] = 1.433,
["medianTime"] = 1.096,
["sampleCount"] = 25
},
{
["npcId"] = 240387,
["spellId"] = 1261217,
["name"] = "Light Edict",
["occurrence"] = 1,
["time"] = 24.5615,
["minTime"] = 24.327,
["maxTime"] = 24.925,
["medianTime"] = 24.5615,
["sampleCount"] = 14
},
{
["npcId"] = 240387,
["spellId"] = 1261218,
["name"] = "Void Edict",
["occurrence"] = 1,
["time"] = 24.598,
["minTime"] = 24.555,
["maxTime"] = 24.854,
["medianTime"] = 24.598,
["sampleCount"] = 5
},
{
["npcId"] = 240387,
["spellId"] = 1246709,
["name"] = "Death Drop",
["occurrence"] = 1,
["time"] = 41.382,
["minTime"] = 20.098,
["maxTime"] = 54.396,
["medianTime"] = 41.382,
["sampleCount"] = 25
}
}
},
[2] = {
["duration"] = 35.819,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 240387,
["spellId"] = 1241333,
["name"] = "Death Drop",
["occurrence"] = 1,
["time"] = 0,
["minTime"] = 0,
["maxTime"] = 0,
["medianTime"] = 0,
["sampleCount"] = 25
}
}
}
},
["collectionFingerprint"] = "51791a961ab0fff2383d369269511907da053580781f0343c82a1f191cad58c5",
["hotfix"] = {

}
}
