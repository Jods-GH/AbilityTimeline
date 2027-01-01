-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1395] = private.BossTimings[1395] or {}
private.BossTimings[1395]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "fdd4cccc9eb11831adf79229e152db581c8f7941028c4e3f9c6cf2b1569e34c9",
["stages"] = {
[1] = {
["duration"] = 79.519,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.217,
["minTime"] = 4.98,
["maxTime"] = 6.775,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 115852,
["name"] = "Cobalt Petrification",
["occurrence"] = 1,
["time"] = 6.228,
["minTime"] = 5.038,
["maxTime"] = 71.46,
["sampleCount"] = 7
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.265,
["minTime"] = 4.969,
["maxTime"] = 12.606,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.267,
["minTime"] = 4.98,
["maxTime"] = 12.993,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 1,
["time"] = 6.268,
["minTime"] = 4.98,
["maxTime"] = 12.975,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116006,
["name"] = "Jade Petrification",
["occurrence"] = 1,
["time"] = 6.4515,
["minTime"] = 4.995,
["maxTime"] = 71.298,
["sampleCount"] = 6
},
{
["npcId"] = 59915,
["spellId"] = 116036,
["name"] = "Jasper Petrification",
["occurrence"] = 1,
["time"] = 6.49,
["minTime"] = 5.1,
["maxTime"] = 71.618,
["sampleCount"] = 9
},
{
["npcId"] = 60047,
["spellId"] = 116057,
["name"] = "Amethyst Petrification",
["occurrence"] = 1,
["time"] = 6.504,
["minTime"] = 5.072,
["maxTime"] = 72.978,
["sampleCount"] = 11
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 1,
["time"] = 11.078,
["minTime"] = 10.051,
["maxTime"] = 11.556,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.535,
["minTime"] = 11.08,
["maxTime"] = 19.476,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.536,
["minTime"] = 11.08,
["maxTime"] = 13.109,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.536,
["minTime"] = 11.081,
["maxTime"] = 19.097,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 2,
["time"] = 12.607,
["minTime"] = 11.08,
["maxTime"] = 19.476,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 1,
["time"] = 12.753,
["minTime"] = 12.331,
["maxTime"] = 13.317,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 130395,
["name"] = "Jasper Chains",
["occurrence"] = 1,
["time"] = 16.951,
["minTime"] = 16.063,
["maxTime"] = 17.577,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.022,
["minTime"] = 16.509,
["maxTime"] = 25.972,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.03,
["minTime"] = 16.508,
["maxTime"] = 25.518,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.03,
["minTime"] = 16.508,
["maxTime"] = 26.14,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 3,
["time"] = 19.098,
["minTime"] = 16.509,
["maxTime"] = 25.939,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 2,
["time"] = 22.423,
["minTime"] = 20.95,
["maxTime"] = 22.888,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.5,
["minTime"] = 22.569,
["maxTime"] = 32.463,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.501,
["minTime"] = 22.567,
["maxTime"] = 32.463,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.502,
["minTime"] = 22.567,
["maxTime"] = 30.793,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 4,
["time"] = 25.59,
["minTime"] = 22.568,
["maxTime"] = 32.382,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 2,
["time"] = 25.819,
["minTime"] = 25.455,
["maxTime"] = 26.331,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 31.072,
["minTime"] = 29.441,
["maxTime"] = 38.942,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 31.967,
["minTime"] = 29.442,
["maxTime"] = 38.941,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 31.968,
["minTime"] = 29.441,
["maxTime"] = 36.844,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 5,
["time"] = 31.992,
["minTime"] = 29.441,
["maxTime"] = 38.849,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 3,
["time"] = 33.737,
["minTime"] = 31.956,
["maxTime"] = 34.298,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 130395,
["name"] = "Jasper Chains",
["occurrence"] = 2,
["time"] = 36.578,
["minTime"] = 36.206,
["maxTime"] = 36.947,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 37.559,
["minTime"] = 35.501,
["maxTime"] = 45.422,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 38.45,
["minTime"] = 35.501,
["maxTime"] = 49.805,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 38.464,
["minTime"] = 35.5,
["maxTime"] = 43.74,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 6,
["time"] = 38.472,
["minTime"] = 35.501,
["maxTime"] = 45.322,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 3,
["time"] = 38.748,
["minTime"] = 38.434,
["maxTime"] = 39.224,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 44.015,
["minTime"] = 41.837,
["maxTime"] = 51.9,
["sampleCount"] = 25
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 44.047,
["minTime"] = 41.838,
["maxTime"] = 55.035,
["sampleCount"] = 25
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 44.932,
["minTime"] = 41.836,
["maxTime"] = 50.185,
["sampleCount"] = 25
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 7,
["time"] = 44.946,
["minTime"] = 41.837,
["maxTime"] = 51.797,
["sampleCount"] = 25
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 4,
["time"] = 44.986,
["minTime"] = 43.28,
["maxTime"] = 45.534,
["sampleCount"] = 23
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 50.382,
["minTime"] = 48.337,
["maxTime"] = 58.395,
["sampleCount"] = 19
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 50.4695,
["minTime"] = 48.337,
["maxTime"] = 61.093,
["sampleCount"] = 20
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 51.392,
["minTime"] = 48.337,
["maxTime"] = 56.69,
["sampleCount"] = 21
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 8,
["time"] = 51.4305,
["minTime"] = 48.337,
["maxTime"] = 58.273,
["sampleCount"] = 20
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 4,
["time"] = 51.762,
["minTime"] = 51.334,
["maxTime"] = 52.157,
["sampleCount"] = 20
},
{
["npcId"] = 59915,
["spellId"] = 130395,
["name"] = "Jasper Chains",
["occurrence"] = 3,
["time"] = 56.04,
["minTime"] = 55.676,
["maxTime"] = 57.363,
["sampleCount"] = 17
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 5,
["time"] = 56.331,
["minTime"] = 54.608,
["maxTime"] = 57.008,
["sampleCount"] = 17
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 56.7715,
["minTime"] = 54.745,
["maxTime"] = 64.878,
["sampleCount"] = 14
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 56.8525,
["minTime"] = 54.745,
["maxTime"] = 64.864,
["sampleCount"] = 14
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 57.0025,
["minTime"] = 54.745,
["maxTime"] = 63.143,
["sampleCount"] = 16
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 9,
["time"] = 57.009,
["minTime"] = 54.745,
["maxTime"] = 63.365,
["sampleCount"] = 15
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.369,
["minTime"] = 59.989,
["maxTime"] = 71.355,
["sampleCount"] = 12
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.373,
["minTime"] = 59.989,
["maxTime"] = 71.355,
["sampleCount"] = 11
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.47,
["minTime"] = 59.989,
["maxTime"] = 71.347,
["sampleCount"] = 11
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 10,
["time"] = 63.484,
["minTime"] = 59.99,
["maxTime"] = 69.631,
["sampleCount"] = 10
},
{
["npcId"] = 60047,
["spellId"] = 115844,
["name"] = "Amethyst Overload",
["occurrence"] = 1,
["time"] = 64.96,
["minTime"] = 64.426,
["maxTime"] = 65.563,
["sampleCount"] = 11
},
{
["npcId"] = 59915,
["spellId"] = 115843,
["name"] = "Jasper Overload",
["occurrence"] = 1,
["time"] = 64.982,
["minTime"] = 64.427,
["maxTime"] = 66.487,
["sampleCount"] = 11
},
{
["npcId"] = 60043,
["spellId"] = 115842,
["name"] = "Jade Overload",
["occurrence"] = 1,
["time"] = 64.984,
["minTime"] = 64.708,
["maxTime"] = 66.049,
["sampleCount"] = 11
},
{
["npcId"] = 60051,
["spellId"] = 115840,
["name"] = "Cobalt Overload",
["occurrence"] = 1,
["time"] = 64.987,
["minTime"] = 64.709,
["maxTime"] = 66.05,
["sampleCount"] = 11
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 5,
["time"] = 66.5475,
["minTime"] = 64.428,
["maxTime"] = 66.755,
["sampleCount"] = 10
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 6,
["time"] = 67.1885,
["minTime"] = 66.372,
["maxTime"] = 68.376,
["sampleCount"] = 10
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 11,
["time"] = 69.885,
["minTime"] = 66.465,
["maxTime"] = 77.838,
["sampleCount"] = 8
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 11,
["time"] = 69.9665,
["minTime"] = 66.466,
["maxTime"] = 77.811,
["sampleCount"] = 8
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 11,
["time"] = 69.9675,
["minTime"] = 66.466,
["maxTime"] = 77.838,
["sampleCount"] = 8
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 11,
["time"] = 69.992,
["minTime"] = 66.466,
["maxTime"] = 71.356,
["sampleCount"] = 7
},
{
["npcId"] = 60043,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 12,
["time"] = 73.046,
["minTime"] = 73.046,
["maxTime"] = 73.046,
["sampleCount"] = 1
},
{
["npcId"] = 60047,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 12,
["time"] = 74.6275,
["minTime"] = 73.047,
["maxTime"] = 76.208,
["sampleCount"] = 2
},
{
["npcId"] = 59915,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 12,
["time"] = 75.442,
["minTime"] = 73.046,
["maxTime"] = 77.838,
["sampleCount"] = 2
},
{
["npcId"] = 59915,
["spellId"] = 130395,
["name"] = "Jasper Chains",
["occurrence"] = 4,
["time"] = 75.615,
["minTime"] = 75.599,
["maxTime"] = 75.71,
["sampleCount"] = 3
},
{
["npcId"] = 60051,
["spellId"] = 125206,
["name"] = "Rend Flesh",
["occurrence"] = 12,
["time"] = 77.812,
["minTime"] = 73.047,
["maxTime"] = 77.839,
["sampleCount"] = 3
},
{
["npcId"] = 60043,
["spellId"] = 116223,
["name"] = "Jade Shards",
["occurrence"] = 7,
["time"] = 77.947,
["minTime"] = 77.812,
["maxTime"] = 79.465,
["sampleCount"] = 3
},
{
["npcId"] = 60051,
["spellId"] = 129424,
["name"] = "Cobalt Mine",
["occurrence"] = 6,
["time"] = 79.4505,
["minTime"] = 79.436,
["maxTime"] = 79.465,
["sampleCount"] = 2
}
}
}
},
["collectionFingerprint"] = "b228f94a349e4307329f2ea02ac66d1b13437c049772991be6e22ba2b731d525",
["hotfix"] = {

}
} end
