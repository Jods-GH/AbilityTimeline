-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1117] = private.BossTimings[1117] or {}
private.BossTimings[1117]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 100,
["partition"] = 5,
["captureDigest"] = "994488e009dcadda4fbe222cf1d5174191aa6807bea7ea106d3ad62e79b2c3e2",
["stages"] = {
[1] = {
["duration"] = 87.469,
["sourcePhaseID"] = 1,
["sampleCount"] = 100,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 15954,
["spellId"] = 54835,
["name"] = "Curse of the Plaguebringer",
["occurrence"] = 1,
["time"] = 11.8745,
["minTime"] = 8.225,
["maxTime"] = 39.133,
["sampleCount"] = 100
},
{
["npcId"] = 15954,
["spellId"] = 54814,
["name"] = "Cripple",
["occurrence"] = 1,
["time"] = 33.3055,
["minTime"] = 30.002,
["maxTime"] = 53.792,
["sampleCount"] = 100
},
{
["npcId"] = 15954,
["spellId"] = 29208,
["name"] = "Blink",
["occurrence"] = 1,
["time"] = 34.57,
["minTime"] = 30.03,
["maxTime"] = 79.214,
["sampleCount"] = 32
},
{
["npcId"] = 15954,
["spellId"] = 29209,
["name"] = "Blink",
["occurrence"] = 1,
["time"] = 35.125,
["minTime"] = 30.163,
["maxTime"] = 81.552,
["sampleCount"] = 37
},
{
["npcId"] = 15954,
["spellId"] = 29211,
["name"] = "Blink",
["occurrence"] = 1,
["time"] = 38.616,
["minTime"] = 30.003,
["maxTime"] = 87.276,
["sampleCount"] = 40
},
{
["npcId"] = 15954,
["spellId"] = 29210,
["name"] = "Blink",
["occurrence"] = 1,
["time"] = 42.765,
["minTime"] = 30.04,
["maxTime"] = 82.468,
["sampleCount"] = 44
},
{
["npcId"] = 15954,
["spellId"] = 54835,
["name"] = "Curse of the Plaguebringer",
["occurrence"] = 2,
["time"] = 66.471,
["minTime"] = 60.661,
["maxTime"] = 85.18,
["sampleCount"] = 96
},
{
["npcId"] = 15954,
["spellId"] = 29210,
["name"] = "Blink",
["occurrence"] = 2,
["time"] = 70.329,
["minTime"] = 70.094,
["maxTime"] = 76.48,
["sampleCount"] = 3
},
{
["npcId"] = 15954,
["spellId"] = 29209,
["name"] = "Blink",
["occurrence"] = 2,
["time"] = 72.793,
["minTime"] = 69.203,
["maxTime"] = 81.138,
["sampleCount"] = 9
},
{
["npcId"] = 15954,
["spellId"] = 29211,
["name"] = "Blink",
["occurrence"] = 2,
["time"] = 72.904,
["minTime"] = 71.108,
["maxTime"] = 79.286,
["sampleCount"] = 7
},
{
["npcId"] = 15954,
["spellId"] = 54814,
["name"] = "Cripple",
["occurrence"] = 2,
["time"] = 73.105,
["minTime"] = 67.862,
["maxTime"] = 87.275,
["sampleCount"] = 77
},
{
["npcId"] = 15954,
["spellId"] = 29208,
["name"] = "Blink",
["occurrence"] = 2,
["time"] = 75.193,
["minTime"] = 69.502,
["maxTime"] = 80.102,
["sampleCount"] = 5
}
}
}
},
["collectionFingerprint"] = "7dec529611a0ffa9e96914145861abcd444fb12a86c8c2d10b05af431f88b647",
["hotfix"] = {

}
} end
