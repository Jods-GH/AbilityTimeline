-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1559] = private.BossTimings[1559] or {}
private.BossTimings[1559]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 4,
["captureDigest"] = "d120690470bdfd5d12ae9e0c2addb88fbd9dfd29c29ba6fd9a16efe860c6b325",
["stages"] = {
[1] = {
["duration"] = 55.372,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 1,
["time"] = 12.578,
["minTime"] = 11.205,
["maxTime"] = 12.836,
["sampleCount"] = 25
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 2,
["time"] = 22.301,
["minTime"] = 17.606,
["maxTime"] = 24.094,
["sampleCount"] = 25
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 3,
["time"] = 30.607,
["minTime"] = 24.1,
["maxTime"] = 32.25,
["sampleCount"] = 18
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 4,
["time"] = 38.519,
["minTime"] = 32.236,
["maxTime"] = 40.224,
["sampleCount"] = 11
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 5,
["time"] = 46.8225,
["minTime"] = 43.646,
["maxTime"] = 48.189,
["sampleCount"] = 6
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 6,
["time"] = 55.372,
["minTime"] = 55.372,
["maxTime"] = 55.372,
["sampleCount"] = 1
}
}
},
[2] = {
["duration"] = 47.358,
["sourcePhaseID"] = 2,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 1,
["time"] = 2.779,
["minTime"] = 1.19,
["maxTime"] = 5.987,
["sampleCount"] = 12
},
{
["npcId"] = 68080,
["spellId"] = 136192,
["name"] = "Lightning Storm",
["occurrence"] = 1,
["time"] = 15.151,
["minTime"] = 13.406,
["maxTime"] = 16.391,
["sampleCount"] = 25
},
{
["npcId"] = 68080,
["spellId"] = 136192,
["name"] = "Lightning Storm",
["occurrence"] = 2,
["time"] = 36.43,
["minTime"] = 34.258,
["maxTime"] = 38.425,
["sampleCount"] = 22
},
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 2,
["time"] = 43.128,
["minTime"] = 43.128,
["maxTime"] = 43.128,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135144,
["name"] = "Frozen Resilience",
["occurrence"] = 1,
["time"] = 46.037,
["minTime"] = 38.047,
["maxTime"] = 49.807,
["sampleCount"] = 25
}
}
},
[3] = {
["duration"] = 66.471,
["sourcePhaseID"] = 3,
["sampleCount"] = 25,
["completedSampleCount"] = 25,
["casts"] = {
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 1,
["time"] = 2.77,
["minTime"] = 1.273,
["maxTime"] = 68.058,
["sampleCount"] = 9
},
{
["npcId"] = 68081,
["spellId"] = 137231,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 3.051,
["minTime"] = 1.272,
["maxTime"] = 56.609,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 3.092,
["minTime"] = 1.314,
["maxTime"] = 7.309,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 2,
["time"] = 3.093,
["minTime"] = 1.315,
["maxTime"] = 20.432,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 3,
["time"] = 3.094,
["minTime"] = 1.316,
["maxTime"] = 20.433,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 4,
["time"] = 3.7615,
["minTime"] = 2.052,
["maxTime"] = 21.353,
["sampleCount"] = 12
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 5,
["time"] = 3.848,
["minTime"] = 2.091,
["maxTime"] = 22.651,
["sampleCount"] = 12
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 6,
["time"] = 3.918,
["minTime"] = 2.092,
["maxTime"] = 25.644,
["sampleCount"] = 12
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 7,
["time"] = 4.639,
["minTime"] = 2.093,
["maxTime"] = 27.319,
["sampleCount"] = 12
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 8,
["time"] = 5.944,
["minTime"] = 2.719,
["maxTime"] = 36.61,
["sampleCount"] = 12
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 9,
["time"] = 7.573,
["minTime"] = 2.871,
["maxTime"] = 36.611,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135145,
["name"] = "Freeze",
["occurrence"] = 1,
["time"] = 18.236,
["minTime"] = 1.65,
["maxTime"] = 35.387,
["sampleCount"] = 9
},
{
["npcId"] = 68081,
["spellId"] = 137228,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 19.538,
["minTime"] = 2.04,
["maxTime"] = 60.413,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 10,
["time"] = 19.999,
["minTime"] = 4.544,
["maxTime"] = 36.612,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 11,
["time"] = 20,
["minTime"] = 4.742,
["maxTime"] = 36.613,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 12,
["time"] = 20.001,
["minTime"] = 5.816,
["maxTime"] = 42.39,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 137230,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 20.39,
["minTime"] = 3.368,
["maxTime"] = 36.115,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 13,
["time"] = 24.829,
["minTime"] = 5.959,
["maxTime"] = 42.488,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 14,
["time"] = 24.83,
["minTime"] = 6.882,
["maxTime"] = 42.553,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 15,
["time"] = 24.831,
["minTime"] = 19.059,
["maxTime"] = 42.658,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 16,
["time"] = 24.832,
["minTime"] = 19.06,
["maxTime"] = 57.961,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 137229,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 25.104,
["minTime"] = 19.623,
["maxTime"] = 53.108,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 17,
["time"] = 25.164,
["minTime"] = 19.066,
["maxTime"] = 57.962,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 18,
["time"] = 25.165,
["minTime"] = 19.067,
["maxTime"] = 59.626,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135145,
["name"] = "Freeze",
["occurrence"] = 2,
["time"] = 29.9225,
["minTime"] = 19.434,
["maxTime"] = 51.671,
["sampleCount"] = 6
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 19,
["time"] = 30.47,
["minTime"] = 19.068,
["maxTime"] = 56.646,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 20,
["time"] = 35.987,
["minTime"] = 19.715,
["maxTime"] = 56.647,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 21,
["time"] = 36.171,
["minTime"] = 20.207,
["maxTime"] = 56.648,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 137226,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 36.577,
["minTime"] = 3.268,
["maxTime"] = 57.92,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 137227,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 36.793,
["minTime"] = 2.025,
["maxTime"] = 53.293,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 22,
["time"] = 38.7685,
["minTime"] = 20.208,
["maxTime"] = 56.649,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 23,
["time"] = 39.107,
["minTime"] = 20.209,
["maxTime"] = 56.65,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 24,
["time"] = 41.7805,
["minTime"] = 20.21,
["maxTime"] = 56.651,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 25,
["time"] = 42.118,
["minTime"] = 20.211,
["maxTime"] = 56.652,
["sampleCount"] = 9
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 26,
["time"] = 42.225,
["minTime"] = 20.212,
["maxTime"] = 56.653,
["sampleCount"] = 9
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 31,
["time"] = 42.23,
["minTime"] = 36.885,
["maxTime"] = 52.464,
["sampleCount"] = 5
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 32,
["time"] = 42.231,
["minTime"] = 38.019,
["maxTime"] = 52.465,
["sampleCount"] = 5
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 46,
["time"] = 43.898,
["minTime"] = 43.898,
["maxTime"] = 43.898,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 47,
["time"] = 43.985,
["minTime"] = 43.985,
["maxTime"] = 43.985,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 48,
["time"] = 44.064,
["minTime"] = 44.064,
["maxTime"] = 44.064,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 49,
["time"] = 44.524,
["minTime"] = 44.524,
["maxTime"] = 44.524,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 50,
["time"] = 44.575,
["minTime"] = 44.575,
["maxTime"] = 44.575,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 51,
["time"] = 44.6,
["minTime"] = 44.6,
["maxTime"] = 44.6,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 29,
["time"] = 47.345,
["minTime"] = 22.758,
["maxTime"] = 56.656,
["sampleCount"] = 8
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 33,
["time"] = 47.349,
["minTime"] = 38.02,
["maxTime"] = 53.118,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 43,
["time"] = 48.391,
["minTime"] = 43.654,
["maxTime"] = 53.128,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 44,
["time"] = 48.4415,
["minTime"] = 43.754,
["maxTime"] = 53.129,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135145,
["name"] = "Freeze",
["occurrence"] = 3,
["time"] = 48.643,
["minTime"] = 37.191,
["maxTime"] = 59.236,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 30,
["time"] = 49.0795,
["minTime"] = 36.884,
["maxTime"] = 59.388,
["sampleCount"] = 8
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 45,
["time"] = 49.8425,
["minTime"] = 43.839,
["maxTime"] = 55.846,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 27,
["time"] = 52.406,
["minTime"] = 20.318,
["maxTime"] = 56.654,
["sampleCount"] = 9
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 28,
["time"] = 52.407,
["minTime"] = 21.752,
["maxTime"] = 56.655,
["sampleCount"] = 9
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 39,
["time"] = 53.124,
["minTime"] = 38.026,
["maxTime"] = 60.46,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 40,
["time"] = 53.125,
["minTime"] = 38.027,
["maxTime"] = 60.461,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 41,
["time"] = 53.126,
["minTime"] = 38.207,
["maxTime"] = 60.462,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 42,
["time"] = 53.127,
["minTime"] = 43.088,
["maxTime"] = 60.688,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 34,
["time"] = 53.1435,
["minTime"] = 38.021,
["maxTime"] = 60.455,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 35,
["time"] = 53.4055,
["minTime"] = 38.022,
["maxTime"] = 60.456,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 36,
["time"] = 53.981,
["minTime"] = 38.023,
["maxTime"] = 60.457,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 37,
["time"] = 54.2995,
["minTime"] = 38.024,
["maxTime"] = 60.458,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 38,
["time"] = 54.781,
["minTime"] = 38.025,
["maxTime"] = 60.459,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 52,
["time"] = 55.876,
["minTime"] = 55.876,
["maxTime"] = 55.876,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 53,
["time"] = 55.877,
["minTime"] = 55.877,
["maxTime"] = 55.877,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 54,
["time"] = 55.878,
["minTime"] = 55.878,
["maxTime"] = 55.878,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 55,
["time"] = 55.879,
["minTime"] = 55.879,
["maxTime"] = 55.879,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 56,
["time"] = 55.88,
["minTime"] = 55.88,
["maxTime"] = 55.88,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 57,
["time"] = 55.881,
["minTime"] = 55.881,
["maxTime"] = 55.881,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 58,
["time"] = 55.882,
["minTime"] = 55.882,
["maxTime"] = 55.882,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 59,
["time"] = 55.883,
["minTime"] = 55.883,
["maxTime"] = 55.883,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 60,
["time"] = 55.884,
["minTime"] = 55.884,
["maxTime"] = 55.884,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 61,
["time"] = 55.885,
["minTime"] = 55.885,
["maxTime"] = 55.885,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 62,
["time"] = 55.886,
["minTime"] = 55.886,
["maxTime"] = 55.886,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 63,
["time"] = 55.887,
["minTime"] = 55.887,
["maxTime"] = 55.887,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 64,
["time"] = 55.888,
["minTime"] = 55.888,
["maxTime"] = 55.888,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 65,
["time"] = 57.759,
["minTime"] = 57.759,
["maxTime"] = 57.759,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135145,
["name"] = "Freeze",
["occurrence"] = 4,
["time"] = 58.835,
["minTime"] = 58.835,
["maxTime"] = 58.835,
["sampleCount"] = 1
},
{
["npcId"] = 68080,
["spellId"] = 136192,
["name"] = "Lightning Storm",
["occurrence"] = 1,
["time"] = 66.47,
["minTime"] = 66.47,
["maxTime"] = 66.47,
["sampleCount"] = 1
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 1,
["time"] = 66.471,
["minTime"] = 66.471,
["maxTime"] = 66.471,
["sampleCount"] = 1
}
}
},
[4] = {
["duration"] = 150.421,
["sourcePhaseID"] = 4,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 2.653,
["minTime"] = 0.111,
["maxTime"] = 14.88,
["sampleCount"] = 25
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 2,
["time"] = 3.1075,
["minTime"] = 1.167,
["maxTime"] = 14.881,
["sampleCount"] = 24
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 3,
["time"] = 3.1615,
["minTime"] = 1.168,
["maxTime"] = 14.882,
["sampleCount"] = 24
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 4,
["time"] = 3.202,
["minTime"] = 1.306,
["maxTime"] = 21.041,
["sampleCount"] = 24
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 5,
["time"] = 3.203,
["minTime"] = 1.307,
["maxTime"] = 21.042,
["sampleCount"] = 24
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 7,
["time"] = 4.964,
["minTime"] = 1.309,
["maxTime"] = 34.374,
["sampleCount"] = 23
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 6,
["time"] = 4.9865,
["minTime"] = 1.308,
["maxTime"] = 21.043,
["sampleCount"] = 24
},
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 1,
["time"] = 8.056,
["minTime"] = 0.681,
["maxTime"] = 71.184,
["sampleCount"] = 25
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 8,
["time"] = 10.144,
["minTime"] = 1.349,
["maxTime"] = 34.375,
["sampleCount"] = 23
},
{
["npcId"] = 68081,
["spellId"] = 137231,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 14.861,
["minTime"] = 1.139,
["maxTime"] = 72.382,
["sampleCount"] = 15
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 9,
["time"] = 15.501,
["minTime"] = 1.542,
["maxTime"] = 34.376,
["sampleCount"] = 22
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 10,
["time"] = 17.049,
["minTime"] = 1.543,
["maxTime"] = 37.229,
["sampleCount"] = 21
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 11,
["time"] = 17.481,
["minTime"] = 1.544,
["maxTime"] = 37.23,
["sampleCount"] = 21
},
{
["npcId"] = 68081,
["spellId"] = 135145,
["name"] = "Freeze",
["occurrence"] = 1,
["time"] = 17.705,
["minTime"] = 1.137,
["maxTime"] = 35.799,
["sampleCount"] = 17
},
{
["npcId"] = 68081,
["spellId"] = 137226,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 19.2705,
["minTime"] = 1.203,
["maxTime"] = 67.926,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 12,
["time"] = 19.327,
["minTime"] = 1.545,
["maxTime"] = 52.233,
["sampleCount"] = 21
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 13,
["time"] = 19.328,
["minTime"] = 1.546,
["maxTime"] = 52.234,
["sampleCount"] = 19
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 14,
["time"] = 19.701,
["minTime"] = 1.632,
["maxTime"] = 53.323,
["sampleCount"] = 19
},
{
["npcId"] = 68081,
["spellId"] = 137227,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 27.921,
["minTime"] = 1.562,
["maxTime"] = 81.771,
["sampleCount"] = 10
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 4,
["time"] = 32.5715,
["minTime"] = 25.948,
["maxTime"] = 95.917,
["sampleCount"] = 20
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 15,
["time"] = 33.23,
["minTime"] = 5.049,
["maxTime"] = 53.324,
["sampleCount"] = 17
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 16,
["time"] = 34.0065,
["minTime"] = 6.046,
["maxTime"] = 55.124,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 17,
["time"] = 34.0075,
["minTime"] = 6.745,
["maxTime"] = 55.125,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 137228,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 35.486,
["minTime"] = 3.109,
["maxTime"] = 87.366,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 137229,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 35.4995,
["minTime"] = 3.197,
["maxTime"] = 71.332,
["sampleCount"] = 14
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 18,
["time"] = 36.086,
["minTime"] = 11.114,
["maxTime"] = 70.085,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 19,
["time"] = 36.443,
["minTime"] = 11.342,
["maxTime"] = 70.086,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 20,
["time"] = 36.444,
["minTime"] = 11.481,
["maxTime"] = 70.087,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 21,
["time"] = 37.331,
["minTime"] = 11.541,
["maxTime"] = 70.088,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 22,
["time"] = 40.0895,
["minTime"] = 11.576,
["maxTime"] = 72.428,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 23,
["time"] = 46.753,
["minTime"] = 11.862,
["maxTime"] = 72.429,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 24,
["time"] = 47.2415,
["minTime"] = 12.002,
["maxTime"] = 72.43,
["sampleCount"] = 16
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 3,
["time"] = 49.5985,
["minTime"] = 17.068,
["maxTime"] = 87.797,
["sampleCount"] = 22
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 40,
["time"] = 50.6155,
["minTime"] = 41.399,
["maxTime"] = 71.149,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135145,
["name"] = "Freeze",
["occurrence"] = 2,
["time"] = 51.431,
["minTime"] = 32.711,
["maxTime"] = 71.149,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 39,
["time"] = 51.783,
["minTime"] = 41.398,
["maxTime"] = 71.148,
["sampleCount"] = 5
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 25,
["time"] = 52.386,
["minTime"] = 12.159,
["maxTime"] = 72.431,
["sampleCount"] = 14
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 41,
["time"] = 52.7045,
["minTime"] = 49.448,
["maxTime"] = 71.15,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 42,
["time"] = 52.7055,
["minTime"] = 49.511,
["maxTime"] = 71.151,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 43,
["time"] = 52.7065,
["minTime"] = 50.795,
["maxTime"] = 71.152,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 44,
["time"] = 52.8655,
["minTime"] = 51.788,
["maxTime"] = 71.153,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 26,
["time"] = 52.992,
["minTime"] = 14.76,
["maxTime"] = 73.065,
["sampleCount"] = 14
},
{
["npcId"] = 68081,
["spellId"] = 137230,
["name"] = "Dead Zone",
["occurrence"] = 1,
["time"] = 53.274,
["minTime"] = 2.467,
["maxTime"] = 70.074,
["sampleCount"] = 15
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 27,
["time"] = 53.326,
["minTime"] = 14.906,
["maxTime"] = 73.245,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 28,
["time"] = 53.327,
["minTime"] = 15.076,
["maxTime"] = 73.413,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 29,
["time"] = 53.328,
["minTime"] = 16.812,
["maxTime"] = 73.847,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 30,
["time"] = 53.329,
["minTime"] = 17.035,
["maxTime"] = 74.93,
["sampleCount"] = 13
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 34,
["time"] = 53.333,
["minTime"] = 35.572,
["maxTime"] = 70.006,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 35,
["time"] = 53.335,
["minTime"] = 35.573,
["maxTime"] = 70.007,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 31,
["time"] = 55.263,
["minTime"] = 35.569,
["maxTime"] = 75.148,
["sampleCount"] = 12
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 50,
["time"] = 58.282,
["minTime"] = 53.633,
["maxTime"] = 65.612,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 51,
["time"] = 58.417,
["minTime"] = 53.634,
["maxTime"] = 65.726,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 32,
["time"] = 59.291,
["minTime"] = 35.57,
["maxTime"] = 75.582,
["sampleCount"] = 11
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 45,
["time"] = 59.6,
["minTime"] = 51.789,
["maxTime"] = 71.154,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 46,
["time"] = 59.601,
["minTime"] = 51.79,
["maxTime"] = 72.04,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 47,
["time"] = 59.602,
["minTime"] = 51.791,
["maxTime"] = 72.916,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135145,
["name"] = "Freeze",
["occurrence"] = 3,
["time"] = 60.2185,
["minTime"] = 50.528,
["maxTime"] = 85.752,
["sampleCount"] = 4
},
{
["npcId"] = 68080,
["spellId"] = 136192,
["name"] = "Lightning Storm",
["occurrence"] = 1,
["time"] = 60.228,
["minTime"] = 2.31,
["maxTime"] = 74.432,
["sampleCount"] = 25
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 48,
["time"] = 60.2355,
["minTime"] = 53.631,
["maxTime"] = 73.586,
["sampleCount"] = 4
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 1,
["time"] = 60.866,
["minTime"] = 1.203,
["maxTime"] = 71.592,
["sampleCount"] = 25
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 49,
["time"] = 61.201,
["minTime"] = 53.632,
["maxTime"] = 74.924,
["sampleCount"] = 4
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 33,
["time"] = 61.692,
["minTime"] = 35.571,
["maxTime"] = 76.183,
["sampleCount"] = 10
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 52,
["time"] = 66.325,
["minTime"] = 53.635,
["maxTime"] = 69.619,
["sampleCount"] = 3
},
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 2,
["time"] = 66.705,
["minTime"] = 16.917,
["maxTime"] = 90.598,
["sampleCount"] = 25
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 5,
["time"] = 67.1605,
["minTime"] = 34.314,
["maxTime"] = 104.085,
["sampleCount"] = 16
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 36,
["time"] = 68.031,
["minTime"] = 37.748,
["maxTime"] = 71.145,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 37,
["time"] = 68.032,
["minTime"] = 37.858,
["maxTime"] = 71.146,
["sampleCount"] = 7
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 2,
["time"] = 68.071,
["minTime"] = 8.415,
["maxTime"] = 79.694,
["sampleCount"] = 23
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 53,
["time"] = 69.62,
["minTime"] = 53.636,
["maxTime"] = 81.775,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 54,
["time"] = 69.621,
["minTime"] = 55.597,
["maxTime"] = 81.776,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 55,
["time"] = 69.622,
["minTime"] = 56.119,
["maxTime"] = 81.777,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 61,
["time"] = 69.7485,
["minTime"] = 69.628,
["maxTime"] = 69.869,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 56,
["time"] = 69.864,
["minTime"] = 69.623,
["maxTime"] = 81.778,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 57,
["time"] = 69.865,
["minTime"] = 69.624,
["maxTime"] = 82.142,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 58,
["time"] = 69.866,
["minTime"] = 69.625,
["maxTime"] = 82.261,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 59,
["time"] = 69.867,
["minTime"] = 69.626,
["maxTime"] = 84.041,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 60,
["time"] = 69.868,
["minTime"] = 69.627,
["maxTime"] = 85.358,
["sampleCount"] = 3
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 62,
["time"] = 69.876,
["minTime"] = 69.87,
["maxTime"] = 69.882,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 38,
["time"] = 69.931,
["minTime"] = 38.891,
["maxTime"] = 71.656,
["sampleCount"] = 7
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 63,
["time"] = 70.45,
["minTime"] = 69.871,
["maxTime"] = 71.029,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 64,
["time"] = 70.5985,
["minTime"] = 69.872,
["maxTime"] = 71.325,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 65,
["time"] = 70.6405,
["minTime"] = 69.873,
["maxTime"] = 71.408,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 66,
["time"] = 72.326,
["minTime"] = 69.874,
["maxTime"] = 74.778,
["sampleCount"] = 2
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 6,
["time"] = 74.145,
["minTime"] = 42.498,
["maxTime"] = 112.17,
["sampleCount"] = 8
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 67,
["time"] = 78.671,
["minTime"] = 69.875,
["maxTime"] = 87.467,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 68,
["time"] = 78.672,
["minTime"] = 69.876,
["maxTime"] = 87.468,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 69,
["time"] = 78.673,
["minTime"] = 69.877,
["maxTime"] = 87.469,
["sampleCount"] = 2
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 70,
["time"] = 78.746,
["minTime"] = 70.022,
["maxTime"] = 87.47,
["sampleCount"] = 2
},
{
["npcId"] = 68080,
["spellId"] = 136192,
["name"] = "Lightning Storm",
["occurrence"] = 2,
["time"] = 82.674,
["minTime"] = 22.986,
["maxTime"] = 97.058,
["sampleCount"] = 25
},
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 3,
["time"] = 84.579,
["minTime"] = 34.719,
["maxTime"] = 111.698,
["sampleCount"] = 25
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 71,
["time"] = 87.471,
["minTime"] = 87.471,
["maxTime"] = 87.471,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 72,
["time"] = 87.472,
["minTime"] = 87.472,
["maxTime"] = 87.472,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 73,
["time"] = 87.473,
["minTime"] = 87.473,
["maxTime"] = 87.473,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 74,
["time"] = 87.96,
["minTime"] = 87.96,
["maxTime"] = 87.96,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 75,
["time"] = 87.989,
["minTime"] = 87.989,
["maxTime"] = 87.989,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 76,
["time"] = 88.054,
["minTime"] = 88.054,
["maxTime"] = 88.054,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 77,
["time"] = 88.233,
["minTime"] = 88.233,
["maxTime"] = 88.233,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 78,
["time"] = 88.277,
["minTime"] = 88.277,
["maxTime"] = 88.277,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 79,
["time"] = 88.391,
["minTime"] = 88.391,
["maxTime"] = 88.391,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 80,
["time"] = 88.476,
["minTime"] = 88.476,
["maxTime"] = 88.476,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 81,
["time"] = 88.756,
["minTime"] = 88.756,
["maxTime"] = 88.756,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 82,
["time"] = 88.858,
["minTime"] = 88.858,
["maxTime"] = 88.858,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 83,
["time"] = 89.475,
["minTime"] = 89.475,
["maxTime"] = 89.475,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 84,
["time"] = 90.222,
["minTime"] = 90.222,
["maxTime"] = 90.222,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 85,
["time"] = 90.333,
["minTime"] = 90.333,
["maxTime"] = 90.333,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 86,
["time"] = 90.408,
["minTime"] = 90.408,
["maxTime"] = 90.408,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 87,
["time"] = 90.724,
["minTime"] = 90.724,
["maxTime"] = 90.724,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 88,
["time"] = 91.612,
["minTime"] = 91.612,
["maxTime"] = 91.612,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 89,
["time"] = 92.317,
["minTime"] = 92.317,
["maxTime"] = 92.317,
["sampleCount"] = 1
},
{
["npcId"] = 68081,
["spellId"] = 135147,
["name"] = "Dead Zone",
["occurrence"] = 90,
["time"] = 93.265,
["minTime"] = 93.265,
["maxTime"] = 93.265,
["sampleCount"] = 1
},
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 4,
["time"] = 97.259,
["minTime"] = 54.126,
["maxTime"] = 136.051,
["sampleCount"] = 21
},
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 5,
["time"] = 97.53,
["minTime"] = 72.791,
["maxTime"] = 136.242,
["sampleCount"] = 6
},
{
["npcId"] = 68080,
["spellId"] = 136192,
["name"] = "Lightning Storm",
["occurrence"] = 3,
["time"] = 104.086,
["minTime"] = 44.039,
["maxTime"] = 115.398,
["sampleCount"] = 9
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 7,
["time"] = 112.558,
["minTime"] = 53.606,
["maxTime"] = 123.505,
["sampleCount"] = 3
},
{
["npcId"] = 68079,
["spellId"] = 134664,
["name"] = "Molten Inferno",
["occurrence"] = 8,
["time"] = 120.632,
["minTime"] = 120.632,
["maxTime"] = 120.632,
["sampleCount"] = 1
},
{
["npcId"] = 68078,
["spellId"] = 134691,
["name"] = "Impale",
["occurrence"] = 6,
["time"] = 138.064,
["minTime"] = 138.064,
["maxTime"] = 138.064,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "79e0e8fd58605cec6059435823a907642448c56c02290fa54ce2089b16955fa8",
["hotfix"] = {

}
} end
