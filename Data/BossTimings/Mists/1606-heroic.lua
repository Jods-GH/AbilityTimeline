-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1606] = private.BossTimings[1606] or {}
private.BossTimings[1606]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 5,
["captureDigest"] = "54db2cc9f9a81a9cb187f2ae612d0e0306bbf49bed538c4dc82cb7da12d3672d",
["stages"] = {
[1] = {
["duration"] = 136.148,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 71859,
["spellId"] = 144291,
["name"] = "Rusted Iron Totem",
["occurrence"] = 1,
["time"] = 6.367,
["minTime"] = 6.027,
["maxTime"] = 8.442,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144291,
["name"] = "Rusted Iron Totem",
["occurrence"] = 1,
["time"] = 6.373,
["minTime"] = 6.032,
["maxTime"] = 8.512,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144328,
["name"] = "Iron Tomb",
["occurrence"] = 1,
["time"] = 7.365,
["minTime"] = 7.042,
["maxTime"] = 9.436,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 1,
["time"] = 7.73,
["minTime"] = 6.687,
["maxTime"] = 8.021,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 1,
["time"] = 7.735,
["minTime"] = 5.042,
["maxTime"] = 8.114,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144330,
["name"] = "Iron Prison",
["occurrence"] = 1,
["time"] = 8.981,
["minTime"] = 8.668,
["maxTime"] = 11.043,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144288,
["name"] = "Poisonmist Totem",
["occurrence"] = 1,
["time"] = 12.667,
["minTime"] = 10.928,
["maxTime"] = 14.894,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144288,
["name"] = "Poisonmist Totem",
["occurrence"] = 1,
["time"] = 12.672,
["minTime"] = 10.936,
["maxTime"] = 14.974,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 1,
["time"] = 13.685,
["minTime"] = 11.963,
["maxTime"] = 15.896,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 2,
["time"] = 14.213,
["minTime"] = 11.124,
["maxTime"] = 15.833,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 1,
["time"] = 15.295,
["minTime"] = 13.543,
["maxTime"] = 17.522,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 2,
["time"] = 17.109,
["minTime"] = 14.39,
["maxTime"] = 17.704,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 3,
["time"] = 20.788,
["minTime"] = 17.641,
["maxTime"] = 24.31,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 3,
["time"] = 24.186,
["minTime"] = 22.825,
["maxTime"] = 37.121,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144289,
["name"] = "Foulstream Totem",
["occurrence"] = 1,
["time"] = 27.344,
["minTime"] = 21.062,
["maxTime"] = 32.689,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144289,
["name"] = "Foulstream Totem",
["occurrence"] = 1,
["time"] = 27.348,
["minTime"] = 21.109,
["maxTime"] = 32.691,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 4,
["time"] = 27.518,
["minTime"] = 22.981,
["maxTime"] = 30.78,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 1,
["time"] = 29.841,
["minTime"] = 23.575,
["maxTime"] = 35.195,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 1,
["time"] = 31.403,
["minTime"] = 25.188,
["maxTime"] = 36.402,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 5,
["time"] = 33.969,
["minTime"] = 29.441,
["maxTime"] = 37.251,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144328,
["name"] = "Iron Tomb",
["occurrence"] = 2,
["time"] = 39.782,
["minTime"] = 38.254,
["maxTime"] = 41.824,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 6,
["time"] = 40.359,
["minTime"] = 35.521,
["maxTime"] = 46.955,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144330,
["name"] = "Iron Prison",
["occurrence"] = 2,
["time"] = 41.479,
["minTime"] = 40.156,
["maxTime"] = 46.272,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 4,
["time"] = 41.767,
["minTime"] = 30.947,
["maxTime"] = 46.784,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144290,
["name"] = "Ashflare Totem",
["occurrence"] = 1,
["time"] = 43.298,
["minTime"] = 29.149,
["maxTime"] = 52.129,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144290,
["name"] = "Ashflare Totem",
["occurrence"] = 1,
["time"] = 43.301,
["minTime"] = 29.153,
["maxTime"] = 52.132,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144070,
["name"] = "Ashen Wall",
["occurrence"] = 1,
["time"] = 44.307,
["minTime"] = 30.172,
["maxTime"] = 53.124,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 2,
["time"] = 46.125,
["minTime"] = 43.368,
["maxTime"] = 47.942,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143973,
["name"] = "Falling Ash",
["occurrence"] = 1,
["time"] = 46.296,
["minTime"] = 35.029,
["maxTime"] = 54.733,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 7,
["time"] = 46.899,
["minTime"] = 42.014,
["maxTime"] = 53.366,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 2,
["time"] = 47.753,
["minTime"] = 45.004,
["maxTime"] = 49.886,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 5,
["time"] = 50.361,
["minTime"] = 46.398,
["maxTime"] = 54.97,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 8,
["time"] = 53.19,
["minTime"] = 48.26,
["maxTime"] = 59.889,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 6,
["time"] = 58.451,
["minTime"] = 53.479,
["maxTime"] = 69.226,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 9,
["time"] = 61.226,
["minTime"] = 53.742,
["maxTime"] = 66.346,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 2,
["time"] = 63.809,
["minTime"] = 57.065,
["maxTime"] = 69.238,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 2,
["time"] = 64.406,
["minTime"] = 58.68,
["maxTime"] = 69.237,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 10,
["time"] = 67.8815,
["minTime"] = 60.221,
["maxTime"] = 74.238,
["sampleCount"] = 24
},
{
["npcId"] = 71859,
["spellId"] = 144328,
["name"] = "Iron Tomb",
["occurrence"] = 3,
["time"] = 71.911,
["minTime"] = 70.114,
["maxTime"] = 74.145,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 11,
["time"] = 74.3715,
["minTime"] = 69.949,
["maxTime"] = 80.759,
["sampleCount"] = 24
},
{
["npcId"] = 71858,
["spellId"] = 144330,
["name"] = "Iron Prison",
["occurrence"] = 3,
["time"] = 75.054,
["minTime"] = 72.235,
["maxTime"] = 79.046,
["sampleCount"] = 24
},
{
["npcId"] = 71859,
["spellId"] = 144070,
["name"] = "Ashen Wall",
["occurrence"] = 2,
["time"] = 75.281,
["minTime"] = 62.352,
["maxTime"] = 85.534,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 7,
["time"] = 76.441,
["minTime"] = 63.357,
["maxTime"] = 79.212,
["sampleCount"] = 24
},
{
["npcId"] = 71858,
["spellId"] = 143973,
["name"] = "Falling Ash",
["occurrence"] = 2,
["time"] = 77.468,
["minTime"] = 67.194,
["maxTime"] = 87.153,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144302,
["name"] = "Bloodlust",
["occurrence"] = 1,
["time"] = 77.677,
["minTime"] = 50.201,
["maxTime"] = 95.253,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 3,
["time"] = 78.289,
["minTime"] = 75.133,
["maxTime"] = 80.279,
["sampleCount"] = 24
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 3,
["time"] = 79.9445,
["minTime"] = 77.161,
["maxTime"] = 82.24,
["sampleCount"] = 24
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 12,
["time"] = 82.314,
["minTime"] = 76.408,
["maxTime"] = 87.168,
["sampleCount"] = 24
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 8,
["time"] = 83.6545,
["minTime"] = 77.029,
["maxTime"] = 87.38,
["sampleCount"] = 24
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 13,
["time"] = 88.69,
["minTime"] = 82.504,
["maxTime"] = 93.644,
["sampleCount"] = 23
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 9,
["time"] = 90.615,
["minTime"] = 83.507,
["maxTime"] = 95.195,
["sampleCount"] = 23
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 14,
["time"] = 95.472,
["minTime"] = 88.989,
["maxTime"] = 100.23,
["sampleCount"] = 21
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 3,
["time"] = 97.388,
["minTime"] = 92.55,
["maxTime"] = 102.744,
["sampleCount"] = 21
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 3,
["time"] = 98.929,
["minTime"] = 94.015,
["maxTime"] = 102.744,
["sampleCount"] = 21
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 15,
["time"] = 103.529,
["minTime"] = 95.876,
["maxTime"] = 106.721,
["sampleCount"] = 17
},
{
["npcId"] = 71859,
["spellId"] = 144328,
["name"] = "Iron Tomb",
["occurrence"] = 4,
["time"] = 104.28,
["minTime"] = 102.574,
["maxTime"] = 106.392,
["sampleCount"] = 18
},
{
["npcId"] = 71858,
["spellId"] = 144330,
["name"] = "Iron Prison",
["occurrence"] = 4,
["time"] = 109.167,
["minTime"] = 105.886,
["maxTime"] = 114.466,
["sampleCount"] = 16
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 16,
["time"] = 109.846,
["minTime"] = 105.359,
["maxTime"] = 114.819,
["sampleCount"] = 15
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 10,
["time"] = 110.2535,
["minTime"] = 89.99,
["maxTime"] = 114.236,
["sampleCount"] = 16
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 4,
["time"] = 110.6715,
["minTime"] = 107.522,
["maxTime"] = 112.375,
["sampleCount"] = 14
},
{
["npcId"] = 71859,
["spellId"] = 144070,
["name"] = "Ashen Wall",
["occurrence"] = 3,
["time"] = 112.383,
["minTime"] = 97.827,
["maxTime"] = 117.723,
["sampleCount"] = 19
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 4,
["time"] = 112.4075,
["minTime"] = 109.125,
["maxTime"] = 114.442,
["sampleCount"] = 14
},
{
["npcId"] = 71858,
["spellId"] = 143973,
["name"] = "Falling Ash",
["occurrence"] = 3,
["time"] = 114.93,
["minTime"] = 104.686,
["maxTime"] = 119.319,
["sampleCount"] = 16
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 17,
["time"] = 116.6975,
["minTime"] = 111.822,
["maxTime"] = 121.293,
["sampleCount"] = 12
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 11,
["time"] = 117.619,
["minTime"] = 98.053,
["maxTime"] = 120.676,
["sampleCount"] = 12
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 18,
["time"] = 121.101,
["minTime"] = 118.299,
["maxTime"] = 124.42,
["sampleCount"] = 7
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 12,
["time"] = 124.053,
["minTime"] = 119.321,
["maxTime"] = 127.173,
["sampleCount"] = 9
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 19,
["time"] = 127.1115,
["minTime"] = 124.745,
["maxTime"] = 135.784,
["sampleCount"] = 6
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 13,
["time"] = 129.45,
["minTime"] = 129.414,
["maxTime"] = 130.496,
["sampleCount"] = 3
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 4,
["time"] = 131.211,
["minTime"] = 129.493,
["maxTime"] = 135.111,
["sampleCount"] = 7
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 20,
["time"] = 132.2825,
["minTime"] = 131.239,
["maxTime"] = 134.022,
["sampleCount"] = 4
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 4,
["time"] = 132.808,
["minTime"] = 131.103,
["maxTime"] = 135.112,
["sampleCount"] = 5
},
{
["npcId"] = 71859,
["spellId"] = 144328,
["name"] = "Iron Tomb",
["occurrence"] = 5,
["time"] = 134.961,
["minTime"] = 134.961,
["maxTime"] = 134.961,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "a139cff5935f214f2907943756d4fe5f2f45a833c7ce57ebd84c899dfe234698",
["hotfix"] = {

}
} end
