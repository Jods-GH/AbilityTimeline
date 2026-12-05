-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[602] = private.BossTimings[602] or {}
private.BossTimings[602]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 10,
["partition"] = 3,
["captureDigest"] = "6d962d7b254436dca44521a2932eb9a641668b31508ada5f171cf71116a52cd1",
["stages"] = {
[1] = {
["duration"] = 85.395,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 22898,
["spellId"] = 41581,
["name"] = "Charge",
["occurrence"] = 1,
["time"] = 71.1765,
["minTime"] = 69.478,
["maxTime"] = 76.177,
["medianTime"] = 71.1765,
["sampleCount"] = 10
},
{
["npcId"] = 22898,
["spellId"] = 40276,
["name"] = "Volcanic Eruption",
["occurrence"] = 1,
["time"] = 77.399,
["minTime"] = 74.318,
["maxTime"] = 79.313,
["medianTime"] = 77.399,
["sampleCount"] = 5
},
{
["npcId"] = 22898,
["spellId"] = 41581,
["name"] = "Charge",
["occurrence"] = 2,
["time"] = 81.998,
["minTime"] = 81.536,
["maxTime"] = 82.764,
["medianTime"] = 81.998,
["sampleCount"] = 3
}
}
}
},
["collectionFingerprint"] = "7b2a669fddc08053895914ed35f5801a31904a8ae032af0fc3afe61e6d1e320f",
["hotfix"] = {

}
}
