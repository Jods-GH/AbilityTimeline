-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[753] = private.BossTimings[753] or {}
private.BossTimings[753]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 10,
["partition"] = 9,
["captureDigest"] = "33c9e5c2e1163c954cdf7077237211c1b049835a87551004b8f9689a308c9852",
["stages"] = {
[1] = {
["duration"] = 18.036,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 32906,
["spellId"] = 62892,
["name"] = "Touch of Eonar",
["occurrence"] = 1,
["time"] = 0.003,
["minTime"] = 0.001,
["maxTime"] = 0.046,
["medianTime"] = 0.003,
["sampleCount"] = 9
},
{
["npcId"] = 32906,
["spellId"] = 62519,
["name"] = "Attuned to Nature",
["occurrence"] = 1,
["time"] = 0.004,
["minTime"] = 0.001,
["maxTime"] = 0.046,
["medianTime"] = 0.004,
["sampleCount"] = 9
},
{
["npcId"] = 32906,
["spellId"] = 62678,
["name"] = "Summon Allies of Nature",
["occurrence"] = 1,
["time"] = 11.207,
["minTime"] = 11.14,
["maxTime"] = 11.588,
["medianTime"] = 11.207,
["sampleCount"] = 6
}
}
}
},
["collectionFingerprint"] = "e196bb3c2e792989611a25669bd6ab06191759940e9169a803ba1f4750452213",
["hotfix"] = {

}
}
