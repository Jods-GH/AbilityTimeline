-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1599] = private.BossTimings[1599] or {}
private.BossTimings[1599]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "occurrence",
["sampleCount"] = 25,
["partition"] = 5,
["captureDigest"] = "3b49f67f7541bc8bf4fc91f6c3cdd5d2d02ad0e365466c313e3c36b61ab00e8c",
["stages"] = {
[1] = {
["duration"] = 173.8265,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 2,
["casts"] = {
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 1,
["time"] = 10.984,
["minTime"] = 8.896,
["maxTime"] = 11.556,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 1,
["time"] = 13.486,
["minTime"] = 12.939,
["maxTime"] = 13.917,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 1,
["time"] = 14.398,
["minTime"] = 13.802,
["maxTime"] = 14.812,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 2,
["time"] = 20.881,
["minTime"] = 18.624,
["maxTime"] = 22.879,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 2,
["time"] = 24.85,
["minTime"] = 24.178,
["maxTime"] = 25.209,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 2,
["time"] = 26.094,
["minTime"] = 25.136,
["maxTime"] = 29.162,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 3,
["time"] = 32.136,
["minTime"] = 28.317,
["maxTime"] = 34.14,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 3,
["time"] = 32.758,
["minTime"] = 30.625,
["maxTime"] = 33.247,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 4,
["time"] = 37.657,
["minTime"] = 36.073,
["maxTime"] = 39.257,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 3,
["time"] = 38.987,
["minTime"] = 36.747,
["maxTime"] = 47.017,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 5,
["time"] = 42.518,
["minTime"] = 41.006,
["maxTime"] = 44.117,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 4,
["time"] = 43.722,
["minTime"] = 38.743,
["maxTime"] = 45.631,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 6,
["time"] = 45.776,
["minTime"] = 44.172,
["maxTime"] = 47.357,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 7,
["time"] = 49.132,
["minTime"] = 47.414,
["maxTime"] = 50.593,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 4,
["time"] = 51.663,
["minTime"] = 48.061,
["maxTime"] = 59.979,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 8,
["time"] = 52.397,
["minTime"] = 50.667,
["maxTime"] = 53.832,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 5,
["time"] = 53.571,
["minTime"] = 50.088,
["maxTime"] = 58.512,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 9,
["time"] = 55.63,
["minTime"] = 53.897,
["maxTime"] = 57.08,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 10,
["time"] = 58.857,
["minTime"] = 57.117,
["maxTime"] = 60.621,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 11,
["time"] = 62.092,
["minTime"] = 60.37,
["maxTime"] = 63.573,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 12,
["time"] = 65.347,
["minTime"] = 63.606,
["maxTime"] = 66.78,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 5,
["time"] = 65.997,
["minTime"] = 60.999,
["maxTime"] = 72.921,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 6,
["time"] = 66.111,
["minTime"] = 59.759,
["maxTime"] = 71.437,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 13,
["time"] = 68.461,
["minTime"] = 66.846,
["maxTime"] = 71.451,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 14,
["time"] = 71.697,
["minTime"] = 70.087,
["maxTime"] = 74.686,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 15,
["time"] = 74.913,
["minTime"] = 73.331,
["maxTime"] = 77.928,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 7,
["time"] = 76.169,
["minTime"] = 69.514,
["maxTime"] = 83.667,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 16,
["time"] = 78.154,
["minTime"] = 76.679,
["maxTime"] = 81.185,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 6,
["time"] = 80.57,
["minTime"] = 74.809,
["maxTime"] = 85.887,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 17,
["time"] = 81.373,
["minTime"] = 79.787,
["maxTime"] = 84.415,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 18,
["time"] = 84.767,
["minTime"] = 83.032,
["maxTime"] = 87.847,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 8,
["time"] = 85.89,
["minTime"] = 80.697,
["maxTime"] = 96.895,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 19,
["time"] = 88.152,
["minTime"] = 86.277,
["maxTime"] = 91.087,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 20,
["time"] = 91.395,
["minTime"] = 89.49,
["maxTime"] = 94.317,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 7,
["time"] = 92.719,
["minTime"] = 90.425,
["maxTime"] = 98.843,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 21,
["time"] = 94.651,
["minTime"] = 92.727,
["maxTime"] = 97.565,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 22,
["time"] = 97.834,
["minTime"] = 95.951,
["maxTime"] = 100.786,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 9,
["time"] = 98.37,
["minTime"] = 92.392,
["maxTime"] = 109.881,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 23,
["time"] = 101.09,
["minTime"] = 99.227,
["maxTime"] = 104.443,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 24,
["time"] = 104.357,
["minTime"] = 102.458,
["maxTime"] = 107.285,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 8,
["time"] = 106.613,
["minTime"] = 102.125,
["maxTime"] = 113.604,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 25,
["time"] = 107.61,
["minTime"] = 105.693,
["maxTime"] = 110.54,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 10,
["time"] = 108.425,
["minTime"] = 102.097,
["maxTime"] = 121.836,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 26,
["time"] = 110.819,
["minTime"] = 108.92,
["maxTime"] = 113.761,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 27,
["time"] = 114.092,
["minTime"] = 112.174,
["maxTime"] = 117.004,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 28,
["time"] = 117.342,
["minTime"] = 115.392,
["maxTime"] = 120.245,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 11,
["time"] = 118.111,
["minTime"] = 113.203,
["maxTime"] = 134.384,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 29,
["time"] = 120.527,
["minTime"] = 118.636,
["maxTime"] = 123.489,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 9,
["time"] = 121.066,
["minTime"] = 116.909,
["maxTime"] = 126.185,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 30,
["time"] = 123.676,
["minTime"] = 121.914,
["maxTime"] = 126.735,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 31,
["time"] = 126.77,
["minTime"] = 125.186,
["maxTime"] = 129.955,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 12,
["time"] = 128.002,
["minTime"] = 122.88,
["maxTime"] = 147.301,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 32,
["time"] = 129.976,
["minTime"] = 128.465,
["maxTime"] = 133.195,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 33,
["time"] = 133.389,
["minTime"] = 131.613,
["maxTime"] = 136.424,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 10,
["time"] = 134.008,
["minTime"] = 129.464,
["maxTime"] = 140.988,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 34,
["time"] = 136.445,
["minTime"] = 134.94,
["maxTime"] = 139.656,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 13,
["time"] = 139.108,
["minTime"] = 132.515,
["maxTime"] = 157.057,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 35,
["time"] = 139.882,
["minTime"] = 138.099,
["maxTime"] = 142.879,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 36,
["time"] = 142.925,
["minTime"] = 141.425,
["maxTime"] = 146.153,
["sampleCount"] = 25
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 37,
["time"] = 146.2535,
["minTime"] = 144.578,
["maxTime"] = 149.37,
["sampleCount"] = 24
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 11,
["time"] = 148.8005,
["minTime"] = 142.398,
["maxTime"] = 155.256,
["sampleCount"] = 24
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 38,
["time"] = 149.7255,
["minTime"] = 147.82,
["maxTime"] = 152.921,
["sampleCount"] = 24
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 14,
["time"] = 150.3945,
["minTime"] = 142.32,
["maxTime"] = 166.734,
["sampleCount"] = 24
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 39,
["time"] = 152.965,
["minTime"] = 151.106,
["maxTime"] = 155.838,
["sampleCount"] = 23
},
{
["npcId"] = 71529,
["spellId"] = 143445,
["name"] = "Fixate",
["occurrence"] = 1,
["time"] = 153.5645,
["minTime"] = 148.534,
["maxTime"] = 158.595,
["sampleCount"] = 2
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 40,
["time"] = 156.21,
["minTime"] = 154.318,
["maxTime"] = 159.111,
["sampleCount"] = 23
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 41,
["time"] = 159.3535,
["minTime"] = 157.549,
["maxTime"] = 162.315,
["sampleCount"] = 22
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 15,
["time"] = 160.377,
["minTime"] = 152.032,
["maxTime"] = 165.074,
["sampleCount"] = 17
},
{
["npcId"] = 71529,
["spellId"] = 143426,
["name"] = "Fearsome Roar",
["occurrence"] = 12,
["time"] = 160.686,
["minTime"] = 156.822,
["maxTime"] = 163.614,
["sampleCount"] = 17
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 42,
["time"] = 162.3755,
["minTime"] = 160.78,
["maxTime"] = 165.552,
["sampleCount"] = 20
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 43,
["time"] = 165.712,
["minTime"] = 164.02,
["maxTime"] = 168.799,
["sampleCount"] = 16
},
{
["npcId"] = 71529,
["spellId"] = 143428,
["name"] = "Tail Lash",
["occurrence"] = 16,
["time"] = 166.6135,
["minTime"] = 161.728,
["maxTime"] = 172.029,
["sampleCount"] = 6
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 44,
["time"] = 168.752,
["minTime"] = 167.352,
["maxTime"] = 170.412,
["sampleCount"] = 9
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 45,
["time"] = 170.8705,
["minTime"] = 170.585,
["maxTime"] = 172.001,
["sampleCount"] = 4
},
{
["npcId"] = 71529,
["spellId"] = 143343,
["name"] = "Deafening Screech",
["occurrence"] = 46,
["time"] = 173.8265,
["minTime"] = 173.817,
["maxTime"] = 173.836,
["sampleCount"] = 2
}
}
},
[2] = {
["duration"] = 15.0465,
["sourcePhaseID"] = 2,
["sampleCount"] = 2,
["completedSampleCount"] = 2,
["casts"] = {
{
["npcId"] = 71529,
["spellId"] = 143440,
["name"] = "Blood Frenzy",
["occurrence"] = 1,
["time"] = 0.001,
["minTime"] = 0.001,
["maxTime"] = 0.001,
["sampleCount"] = 2
},
{
["npcId"] = 71529,
["spellId"] = 143445,
["name"] = "Fixate",
["occurrence"] = 1,
["time"] = 11.744,
["minTime"] = 11.744,
["maxTime"] = 11.744,
["sampleCount"] = 1
}
}
},
[3] = {
["duration"] = 0.26,
["sourcePhaseID"] = 1,
["sampleCount"] = 2,
["completedSampleCount"] = 0,
["casts"] = {

}
}
},
["collectionFingerprint"] = "bdd0cbea210d37f32326b84f6fa3df158004a1698237d01986e4ab1ec7265337",
["hotfix"] = {

}
} end
