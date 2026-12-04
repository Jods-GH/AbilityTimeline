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
["sampleCount"] = 10,
["partition"] = 3,
["captureDigest"] = "e73884a4567ec9b619ba7b12a5b0d96826c524f8ce42035e13e6b0c98329e520",
["stages"] = {
[1] = {
["duration"] = 37.5565,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 10,
["casts"] = {
{
["npcId"] = 240387,
["spellId"] = 1242515,
["name"] = "Voidlight Convergence",
["occurrence"] = 1,
["time"] = 1.145,
["minTime"] = 0.847,
["maxTime"] = 1.433,
["medianTime"] = 1.145,
["sampleCount"] = 10
},
{
["npcId"] = 240387,
["spellId"] = 1261217,
["name"] = "Light Edict",
["occurrence"] = 1,
["time"] = 24.529,
["minTime"] = 24.399,
["maxTime"] = 24.925,
["medianTime"] = 24.529,
["sampleCount"] = 4
},
{
["npcId"] = 240387,
["spellId"] = 1261218,
["name"] = "Void Edict",
["occurrence"] = 1,
["time"] = 24.603,
["minTime"] = 24.555,
["maxTime"] = 24.651,
["medianTime"] = 24.603,
["sampleCount"] = 2
},
{
["npcId"] = 240387,
["spellId"] = 1246709,
["name"] = "Death Drop",
["occurrence"] = 1,
["time"] = 36.9595,
["minTime"] = 20.098,
["maxTime"] = 49.757,
["medianTime"] = 36.9595,
["sampleCount"] = 10
}
}
},
[2] = {
["duration"] = 35.819,
["sourcePhaseID"] = 2,
["sampleCount"] = 10,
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
["sampleCount"] = 10
}
}
}
},
["collectionFingerprint"] = "51791a961ab0fff2383d369269511907da053580781f0343c82a1f191cad58c5",
["hotfix"] = {

}
}
