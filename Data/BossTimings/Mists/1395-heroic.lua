-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1395] = private.BossTimings[1395] or {}
private.BossTimings[1395]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "38282590e6de42fd1e82d4a714c0ae2c878c3ba9eb7d5abc6171a517ec9422c8",
["stages"] = {
[1] = {
["duration"] = 68.467,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 60047,
["spellId"] = 116057,
["name"] = "Amethyst Petrification",
["occurrence"] = 1,
["time"] = 5.701,
["minTime"] = 5.09,
["maxTime"] = 6.701,
["sampleCount"] = 8
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.154,
["minTime"] = 5.041,
["maxTime"] = 6.677,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.16,
["minTime"] = 5.041,
["maxTime"] = 12.746,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.167,
["minTime"] = 5.042,
["maxTime"] = 19.155,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116006,
["name"] = "Jade Petrification",
["occurrence"] = 1,
["time"] = 6.171,
["minTime"] = 6.108,
["maxTime"] = 6.194,
["sampleCount"] = 3
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.187,
["minTime"] = 5.042,
["maxTime"] = 12.711,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 116036,
["name"] = "Jasper Petrification",
["occurrence"] = 1,
["time"] = 6.2135,
["minTime"] = 5.219,
["maxTime"] = 6.523,
["sampleCount"] = 6
},
{
["npcId"] = 60051,
["spellId"] = 115852,
["name"] = "Cobalt Petrification",
["occurrence"] = 1,
["time"] = 6.2625,
["minTime"] = 5.109,
["maxTime"] = 6.682,
["sampleCount"] = 8
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 1,
["time"] = 11.109,
["minTime"] = 10.087,
["maxTime"] = 11.518,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.63,
["minTime"] = 11.192,
["maxTime"] = 26.06,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.656,
["minTime"] = 11.192,
["maxTime"] = 30.869,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.66,
["minTime"] = 11.192,
["maxTime"] = 19.222,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.666,
["minTime"] = 11.191,
["maxTime"] = 30.848,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 1,
["time"] = 12.738,
["minTime"] = 12.116,
["maxTime"] = 13.307,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 130395,
["name"] = "Jasper Chains",
["occurrence"] = 1,
["time"] = 16.987,
["minTime"] = 16.209,
["maxTime"] = 17.538,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.102,
["minTime"] = 16.453,
["maxTime"] = 50.302,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.115,
["minTime"] = 16.452,
["maxTime"] = 32.524,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.14,
["minTime"] = 16.452,
["maxTime"] = 30.869,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.141,
["minTime"] = 16.452,
["maxTime"] = 43.846,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 2,
["time"] = 22.459,
["minTime"] = 21.073,
["maxTime"] = 22.862,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.519,
["minTime"] = 22.919,
["maxTime"] = 56.748,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.582,
["minTime"] = 22.918,
["maxTime"] = 38.64,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.594,
["minTime"] = 22.918,
["maxTime"] = 50.302,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.606,
["minTime"] = 22.919,
["maxTime"] = 43.847,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 2,
["time"] = 25.947,
["minTime"] = 25.52,
["maxTime"] = 26.328,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 31.144,
["minTime"] = 28.991,
["maxTime"] = 63.253,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 31.145,
["minTime"] = 28.991,
["maxTime"] = 45.104,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 32.154,
["minTime"] = 28.99,
["maxTime"] = 56.747,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 32.155,
["minTime"] = 28.991,
["maxTime"] = 50.303,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 3,
["time"] = 33.741,
["minTime"] = 31.21,
["maxTime"] = 34.191,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 130395,
["name"] = "Jasper Chains",
["occurrence"] = 2,
["time"] = 36.739,
["minTime"] = 36.316,
["maxTime"] = 37.097,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 37.4175,
["minTime"] = 35.763,
["maxTime"] = 45.103,
["sampleCount"] = 24
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 37.424,
["minTime"] = 35.764,
["maxTime"] = 50.415,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 38.589,
["minTime"] = 35.763,
["maxTime"] = 63.253,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 38.59,
["minTime"] = 35.765,
["maxTime"] = 56.748,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 3,
["time"] = 38.874,
["minTime"] = 38.547,
["maxTime"] = 39.327,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 43.9015,
["minTime"] = 41.936,
["maxTime"] = 50.415,
["sampleCount"] = 24
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 43.91,
["minTime"] = 41.936,
["maxTime"] = 56.46,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 45.036,
["minTime"] = 41.936,
["maxTime"] = 51.834,
["sampleCount"] = 24
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 45.051,
["minTime"] = 41.936,
["maxTime"] = 63.254,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 4,
["time"] = 45.108,
["minTime"] = 42.554,
["maxTime"] = 45.528,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 50.3845,
["minTime"] = 48.436,
["maxTime"] = 56.46,
["sampleCount"] = 24
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 50.389,
["minTime"] = 48.436,
["maxTime"] = 61.704,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 50.436,
["minTime"] = 48.71,
["maxTime"] = 56.819,
["sampleCount"] = 23
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 50.555,
["minTime"] = 48.435,
["maxTime"] = 58.292,
["sampleCount"] = 23
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 4,
["time"] = 51.8395,
["minTime"] = 51.486,
["maxTime"] = 52.292,
["sampleCount"] = 24
},
{
["npcId"] = 59915,
["spellId"] = 130395,
["name"] = "Jasper Chains",
["occurrence"] = 3,
["time"] = 56.106,
["minTime"] = 55.67,
["maxTime"] = 57.758,
["sampleCount"] = 23
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 5,
["time"] = 56.364,
["minTime"] = 53.647,
["maxTime"] = 56.891,
["sampleCount"] = 23
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 56.8,
["minTime"] = 54.886,
["maxTime"] = 64.756,
["sampleCount"] = 21
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 56.819,
["minTime"] = 54.886,
["maxTime"] = 63.323,
["sampleCount"] = 21
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 56.834,
["minTime"] = 54.886,
["maxTime"] = 63.325,
["sampleCount"] = 21
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 56.856,
["minTime"] = 55.209,
["maxTime"] = 64.753,
["sampleCount"] = 18
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.3055,
["minTime"] = 61.651,
["maxTime"] = 64.922,
["sampleCount"] = 10
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.306,
["minTime"] = 61.652,
["maxTime"] = 64.923,
["sampleCount"] = 10
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.306,
["minTime"] = 61.652,
["maxTime"] = 64.925,
["sampleCount"] = 10
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.325,
["minTime"] = 61.651,
["maxTime"] = 64.926,
["sampleCount"] = 9
},
{
["npcId"] = 59915,
["spellId"] = 115843,
["name"] = "Jasper Overload",
["occurrence"] = 1,
["time"] = 64.837,
["minTime"] = 63.535,
["maxTime"] = 64.962,
["sampleCount"] = 8
},
{
["npcId"] = 60047,
["spellId"] = 115844,
["name"] = "Amethyst Overload",
["occurrence"] = 1,
["time"] = 64.923,
["minTime"] = 63.627,
["maxTime"] = 65.16,
["sampleCount"] = 7
},
{
["npcId"] = 60043,
["spellId"] = 115842,
["name"] = "Jade Overload",
["occurrence"] = 1,
["time"] = 64.9325,
["minTime"] = 64.562,
["maxTime"] = 65.259,
["sampleCount"] = 8
},
{
["npcId"] = 60051,
["spellId"] = 115840,
["name"] = "Cobalt Overload",
["occurrence"] = 1,
["time"] = 64.953,
["minTime"] = 64.56,
["maxTime"] = 66.12,
["sampleCount"] = 8
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 5,
["time"] = 66.0975,
["minTime"] = 64.923,
["maxTime"] = 66.557,
["sampleCount"] = 4
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 6,
["time"] = 66.556,
["minTime"] = 66.121,
["maxTime"] = 66.766,
["sampleCount"] = 3
}
}
}
},
["collectionFingerprint"] = "86dff904c0be8320dcf21d74fbcdd094d62285b0bb20a861a421b4104104df4e",
["hotfix"] = {

}
} end
