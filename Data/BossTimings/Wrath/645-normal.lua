-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[645] = private.BossTimings[645] or {}
private.BossTimings[645]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 7,
["captureDigest"] = "161a075e8c82806c6d6dfc774c5e47f47eb338975912b94937a5d05ff3adedfa",
["stages"] = {
[1] = {
["duration"] = 83.955,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 34564,
["spellId"] = 66012,
["name"] = "Freezing Slash",
["occurrence"] = 1,
["time"] = 24.164,
["minTime"] = 20.774,
["maxTime"] = 38.506,
["sampleCount"] = 25
},
{
["npcId"] = 34564,
["spellId"] = 66013,
["name"] = "Penetrating Cold",
["occurrence"] = 1,
["time"] = 24.286,
["minTime"] = 17.712,
["maxTime"] = 40.126,
["sampleCount"] = 25
},
{
["npcId"] = 34564,
["spellId"] = 66012,
["name"] = "Freezing Slash",
["occurrence"] = 2,
["time"] = 48.141,
["minTime"] = 41.782,
["maxTime"] = 72.511,
["sampleCount"] = 25
},
{
["npcId"] = 34564,
["spellId"] = 66013,
["name"] = "Penetrating Cold",
["occurrence"] = 2,
["time"] = 48.149,
["minTime"] = 36.939,
["maxTime"] = 75.745,
["sampleCount"] = 25
},
{
["npcId"] = 34564,
["spellId"] = 66118,
["name"] = "Leeching Swarm",
["occurrence"] = 1,
["time"] = 52.865,
["minTime"] = 49.587,
["maxTime"] = 54.911,
["sampleCount"] = 25
},
{
["npcId"] = 34564,
["spellId"] = 66013,
["name"] = "Penetrating Cold",
["occurrence"] = 3,
["time"] = 69.307,
["minTime"] = 56.604,
["maxTime"] = 80.535,
["sampleCount"] = 21
},
{
["npcId"] = 34564,
["spellId"] = 66012,
["name"] = "Freezing Slash",
["occurrence"] = 3,
["time"] = 73.996,
["minTime"] = 64.415,
["maxTime"] = 80.702,
["sampleCount"] = 21
},
{
["npcId"] = 34564,
["spellId"] = 66013,
["name"] = "Penetrating Cold",
["occurrence"] = 4,
["time"] = 80.592,
["minTime"] = 77.649,
["maxTime"] = 82.365,
["sampleCount"] = 4
}
}
}
},
["collectionFingerprint"] = "0206b64480465d60203a06daeb6fad93efcaa69a2af9b2ee7d93d3ff3d679c59",
["hotfix"] = {

}
} end
