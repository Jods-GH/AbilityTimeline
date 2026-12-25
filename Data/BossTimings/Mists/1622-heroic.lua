-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1622] = private.BossTimings[1622] or {}
private.BossTimings[1622]["heroic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "all-enemies",
["stageMode"] = "occurrence",
["sampleCount"] = 10,
["partition"] = 5,
["captureDigest"] = "48c7df56066180b040bd67cc19035c2f2e40f8f13fa1c8a3bca68a20a5f28e7b",
["stages"] = {
[1] = {
["duration"] = 308.716,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 10,
["casts"] = {
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 1,
["time"] = 8.214,
["minTime"] = 6.643,
["maxTime"] = 13.319,
["sampleCount"] = 10
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 1,
["time"] = 14.488,
["minTime"] = 12.409,
["maxTime"] = 76.44,
["sampleCount"] = 9
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 1,
["time"] = 19.8235,
["minTime"] = 16.332,
["maxTime"] = 27.627,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 2,
["time"] = 20.185,
["minTime"] = 17.751,
["maxTime"] = 28.675,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 3,
["time"] = 29.3435,
["minTime"] = 25.358,
["maxTime"] = 291.358,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 1,
["time"] = 32.675,
["minTime"] = 24.189,
["maxTime"] = 302.469,
["sampleCount"] = 5
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 4,
["time"] = 35.948,
["minTime"] = 27.759,
["maxTime"] = 301.08,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 5,
["time"] = 38.789,
["minTime"] = 35.673,
["maxTime"] = 307.483,
["sampleCount"] = 9
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 6,
["time"] = 45.269,
["minTime"] = 37.586,
["maxTime"] = 292.768,
["sampleCount"] = 5
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 1,
["time"] = 45.5785,
["minTime"] = 15.584,
["maxTime"] = 122.431,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 10,
["time"] = 61.041,
["minTime"] = 61.041,
["maxTime"] = 61.041,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 11,
["time"] = 62.263,
["minTime"] = 62.263,
["maxTime"] = 62.263,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 11,
["time"] = 66.282,
["minTime"] = 66.282,
["maxTime"] = 66.282,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 2,
["time"] = 66.901,
["minTime"] = 19.351,
["maxTime"] = 79.251,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 12,
["time"] = 69.141,
["minTime"] = 69.141,
["maxTime"] = 69.141,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 13,
["time"] = 70.748,
["minTime"] = 70.748,
["maxTime"] = 70.748,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 14,
["time"] = 70.76,
["minTime"] = 70.76,
["maxTime"] = 70.76,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 12,
["time"] = 72.262,
["minTime"] = 72.262,
["maxTime"] = 72.262,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 15,
["time"] = 72.385,
["minTime"] = 72.385,
["maxTime"] = 72.385,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 13,
["time"] = 72.463,
["minTime"] = 72.463,
["maxTime"] = 72.463,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 14,
["time"] = 73.65,
["minTime"] = 73.65,
["maxTime"] = 73.65,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 3,
["time"] = 73.7495,
["minTime"] = 66.273,
["maxTime"] = 157.955,
["sampleCount"] = 8
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 15,
["time"] = 73.893,
["minTime"] = 73.893,
["maxTime"] = 73.893,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 16,
["time"] = 74.005,
["minTime"] = 74.005,
["maxTime"] = 74.005,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 1,
["time"] = 74.2205,
["minTime"] = 15.13,
["maxTime"] = 119.846,
["sampleCount"] = 10
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 2,
["time"] = 74.342,
["minTime"] = 22.956,
["maxTime"] = 162.872,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 16,
["time"] = 75.277,
["minTime"] = 75.277,
["maxTime"] = 75.277,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 2,
["time"] = 75.6725,
["minTime"] = 16.64,
["maxTime"] = 130.448,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 2,
["time"] = 76.48,
["minTime"] = 15.319,
["maxTime"] = 238.055,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 17,
["time"] = 78.128,
["minTime"] = 78.128,
["maxTime"] = 78.128,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 18,
["time"] = 80.086,
["minTime"] = 80.086,
["maxTime"] = 80.086,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 19,
["time"] = 80.087,
["minTime"] = 80.087,
["maxTime"] = 80.087,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 17,
["time"] = 80.279,
["minTime"] = 80.279,
["maxTime"] = 80.279,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 18,
["time"] = 81.435,
["minTime"] = 81.435,
["maxTime"] = 81.435,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 19,
["time"] = 81.558,
["minTime"] = 81.558,
["maxTime"] = 81.558,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 20,
["time"] = 82.044,
["minTime"] = 82.044,
["maxTime"] = 82.044,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 146757,
["name"] = "Chain Heal",
["occurrence"] = 1,
["time"] = 82.077,
["minTime"] = 82.077,
["maxTime"] = 82.077,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 20,
["time"] = 82.078,
["minTime"] = 82.078,
["maxTime"] = 82.078,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 21,
["time"] = 83.486,
["minTime"] = 83.486,
["maxTime"] = 83.486,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 146753,
["name"] = "Healing Tide Totem",
["occurrence"] = 1,
["time"] = 85.33,
["minTime"] = 83.336,
["maxTime"] = 89.326,
["sampleCount"] = 9
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 21,
["time"] = 86.594,
["minTime"] = 86.594,
["maxTime"] = 86.594,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 22,
["time"] = 86.595,
["minTime"] = 86.595,
["maxTime"] = 86.595,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 23,
["time"] = 88.549,
["minTime"] = 88.549,
["maxTime"] = 88.549,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 24,
["time"] = 88.55,
["minTime"] = 88.55,
["maxTime"] = 88.55,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 2,
["time"] = 89.55,
["minTime"] = 70.797,
["maxTime"] = 269.277,
["sampleCount"] = 3
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 2,
["time"] = 89.551,
["minTime"] = 70.798,
["maxTime"] = 269.277,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 22,
["time"] = 89.944,
["minTime"] = 89.944,
["maxTime"] = 89.944,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 23,
["time"] = 92.051,
["minTime"] = 92.051,
["maxTime"] = 92.051,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 25,
["time"] = 93.406,
["minTime"] = 93.406,
["maxTime"] = 93.406,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 24,
["time"] = 93.573,
["minTime"] = 93.573,
["maxTime"] = 93.573,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 25,
["time"] = 93.574,
["minTime"] = 93.574,
["maxTime"] = 93.574,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 26,
["time"] = 94.913,
["minTime"] = 94.913,
["maxTime"] = 94.913,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 26,
["time"] = 95.021,
["minTime"] = 95.021,
["maxTime"] = 95.021,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 27,
["time"] = 96.618,
["minTime"] = 96.618,
["maxTime"] = 96.618,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 28,
["time"] = 97.844,
["minTime"] = 97.844,
["maxTime"] = 97.844,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 27,
["time"] = 98.022,
["minTime"] = 98.022,
["maxTime"] = 98.022,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 29,
["time"] = 99.485,
["minTime"] = 99.485,
["maxTime"] = 99.485,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 28,
["time"] = 100.838,
["minTime"] = 100.838,
["maxTime"] = 100.838,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 29,
["time"] = 101.132,
["minTime"] = 101.132,
["maxTime"] = 101.132,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 30,
["time"] = 102.703,
["minTime"] = 102.703,
["maxTime"] = 102.703,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 31,
["time"] = 102.704,
["minTime"] = 102.704,
["maxTime"] = 102.704,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 3,
["time"] = 103.5505,
["minTime"] = 25.045,
["maxTime"] = 270.72,
["sampleCount"] = 8
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 3,
["time"] = 104.3955,
["minTime"] = 26.565,
["maxTime"] = 239.56,
["sampleCount"] = 8
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 32,
["time"] = 104.738,
["minTime"] = 104.738,
["maxTime"] = 104.738,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 30,
["time"] = 105.72,
["minTime"] = 105.72,
["maxTime"] = 105.72,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 31,
["time"] = 106.009,
["minTime"] = 106.009,
["maxTime"] = 106.009,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 33,
["time"] = 106.342,
["minTime"] = 106.342,
["maxTime"] = 106.342,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 32,
["time"] = 107.021,
["minTime"] = 107.021,
["maxTime"] = 107.021,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 34,
["time"] = 107.556,
["minTime"] = 107.556,
["maxTime"] = 107.556,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 33,
["time"] = 109.425,
["minTime"] = 109.425,
["maxTime"] = 109.425,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 3,
["time"] = 109.924,
["minTime"] = 109.924,
["maxTime"] = 109.924,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 3,
["time"] = 109.925,
["minTime"] = 109.925,
["maxTime"] = 109.925,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 34,
["time"] = 110.917,
["minTime"] = 110.917,
["maxTime"] = 110.917,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 35,
["time"] = 112.815,
["minTime"] = 112.815,
["maxTime"] = 112.815,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 36,
["time"] = 112.816,
["minTime"] = 112.816,
["maxTime"] = 112.816,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 35,
["time"] = 114.002,
["minTime"] = 114.002,
["maxTime"] = 114.002,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 115.423,
["minTime"] = 65.283,
["maxTime"] = 118.76,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 37,
["time"] = 116.066,
["minTime"] = 116.066,
["maxTime"] = 116.066,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 116.433,
["minTime"] = 65.49,
["maxTime"] = 120.661,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 116.8105,
["minTime"] = 66.039,
["maxTime"] = 120.755,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 36,
["time"] = 117.008,
["minTime"] = 117.008,
["maxTime"] = 117.008,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 37,
["time"] = 117.561,
["minTime"] = 117.561,
["maxTime"] = 117.561,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 117.6335,
["minTime"] = 65.298,
["maxTime"] = 121.516,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 38,
["time"] = 119.073,
["minTime"] = 119.073,
["maxTime"] = 119.073,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 119.49,
["minTime"] = 70.017,
["maxTime"] = 122.078,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 120.8645,
["minTime"] = 69.122,
["maxTime"] = 132.414,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 38,
["time"] = 120.896,
["minTime"] = 120.896,
["maxTime"] = 120.896,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 121.6625,
["minTime"] = 70.735,
["maxTime"] = 268.874,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 122.3205,
["minTime"] = 71.569,
["maxTime"] = 133.543,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 123.4915,
["minTime"] = 73.321,
["maxTime"] = 134.382,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 39,
["time"] = 123.905,
["minTime"] = 123.905,
["maxTime"] = 123.905,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 124.0595,
["minTime"] = 76.242,
["maxTime"] = 135.081,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 39,
["time"] = 124.122,
["minTime"] = 124.122,
["maxTime"] = 124.122,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 125.109,
["minTime"] = 72.346,
["maxTime"] = 268.93,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 125.141,
["minTime"] = 75.601,
["maxTime"] = 275.375,
["sampleCount"] = 9
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 40,
["time"] = 125.747,
["minTime"] = 125.747,
["maxTime"] = 125.747,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 40,
["time"] = 126.429,
["minTime"] = 126.429,
["maxTime"] = 126.429,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 126.537,
["minTime"] = 76.443,
["maxTime"] = 269.884,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 126.982,
["minTime"] = 78.964,
["maxTime"] = 269.945,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 41,
["time"] = 127.132,
["minTime"] = 127.132,
["maxTime"] = 127.132,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 42,
["time"] = 127.133,
["minTime"] = 127.133,
["maxTime"] = 127.133,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 127.415,
["minTime"] = 82.728,
["maxTime"] = 269.966,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 128.374,
["minTime"] = 75.602,
["maxTime"] = 280.223,
["sampleCount"] = 9
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 43,
["time"] = 128.752,
["minTime"] = 128.752,
["maxTime"] = 128.752,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 41,
["time"] = 128.968,
["minTime"] = 128.968,
["maxTime"] = 128.968,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 1,
["time"] = 129.8,
["minTime"] = 122.623,
["maxTime"] = 134.187,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 129.8055,
["minTime"] = 86.502,
["maxTime"] = 277.251,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 129.905,
["minTime"] = 78.841,
["maxTime"] = 289.93,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 129.923,
["minTime"] = 86.202,
["maxTime"] = 276.973,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 130.333,
["minTime"] = 88.623,
["maxTime"] = 281.637,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 131.629,
["minTime"] = 82.075,
["maxTime"] = 269.805,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 44,
["time"] = 131.977,
["minTime"] = 131.977,
["maxTime"] = 131.977,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 42,
["time"] = 132.216,
["minTime"] = 132.216,
["maxTime"] = 132.216,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 133.017,
["minTime"] = 119.293,
["maxTime"] = 267.217,
["sampleCount"] = 9
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 4,
["time"] = 133.153,
["minTime"] = 26.566,
["maxTime"] = 276.962,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 133.247,
["minTime"] = 85.297,
["maxTime"] = 270.574,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 13,
["time"] = 133.339,
["minTime"] = 88.66,
["maxTime"] = 281.815,
["sampleCount"] = 7
},
{
["npcId"] = 72357,
["spellId"] = 147688,
["name"] = "Arcing Smash",
["occurrence"] = 1,
["time"] = 133.452,
["minTime"] = 133.452,
["maxTime"] = 133.452,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 43,
["time"] = 133.83,
["minTime"] = 133.83,
["maxTime"] = 133.83,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 1,
["time"] = 133.9715,
["minTime"] = 133.464,
["maxTime"] = 136.265,
["sampleCount"] = 10
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 2,
["time"] = 134.276,
["minTime"] = 133.465,
["maxTime"] = 147.618,
["sampleCount"] = 9
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 1,
["time"] = 134.907,
["minTime"] = 134.465,
["maxTime"] = 137.278,
["sampleCount"] = 9
},
{
["npcId"] = 72357,
["spellId"] = 147683,
["name"] = "Thunder Clap",
["occurrence"] = 1,
["time"] = 135.081,
["minTime"] = 134.307,
["maxTime"] = 136.469,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 45,
["time"] = 135.204,
["minTime"] = 135.204,
["maxTime"] = 135.204,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 46,
["time"] = 135.335,
["minTime"] = 135.335,
["maxTime"] = 135.335,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 2,
["time"] = 135.369,
["minTime"] = 134.466,
["maxTime"] = 147.025,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 14,
["time"] = 135.684,
["minTime"] = 91.807,
["maxTime"] = 287.139,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 44,
["time"] = 135.846,
["minTime"] = 135.846,
["maxTime"] = 135.846,
["sampleCount"] = 1
},
{
["npcId"] = 72357,
["spellId"] = 147688,
["name"] = "Arcing Smash",
["occurrence"] = 2,
["time"] = 136.677,
["minTime"] = 136.677,
["maxTime"] = 136.677,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 137.026,
["minTime"] = 85.298,
["maxTime"] = 273.301,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 47,
["time"] = 137.334,
["minTime"] = 137.334,
["maxTime"] = 137.334,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 15,
["time"] = 137.813,
["minTime"] = 91.93,
["maxTime"] = 287.183,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 14,
["time"] = 138.9165,
["minTime"] = 91.768,
["maxTime"] = 272.71,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 17,
["time"] = 138.9485,
["minTime"] = 120.659,
["maxTime"] = 276.556,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 139.7265,
["minTime"] = 88.522,
["maxTime"] = 274.914,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 16,
["time"] = 139.902,
["minTime"] = 95.444,
["maxTime"] = 291.753,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 18,
["time"] = 140.1805,
["minTime"] = 120.727,
["maxTime"] = 282.986,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 140.472,
["minTime"] = 133.025,
["maxTime"] = 286.468,
["sampleCount"] = 7
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 2,
["time"] = 140.77,
["minTime"] = 129.1,
["maxTime"] = 150.857,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 13,
["time"] = 141.336,
["minTime"] = 88.523,
["maxTime"] = 281.399,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 18,
["time"] = 141.366,
["minTime"] = 118.957,
["maxTime"] = 269.172,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 45,
["time"] = 141.942,
["minTime"] = 141.942,
["maxTime"] = 141.942,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 46,
["time"] = 141.943,
["minTime"] = 141.943,
["maxTime"] = 141.943,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 47,
["time"] = 141.944,
["minTime"] = 141.944,
["maxTime"] = 141.944,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 5,
["time"] = 142.189,
["minTime"] = 39.657,
["maxTime"] = 287.564,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 48,
["time"] = 142.941,
["minTime"] = 142.941,
["maxTime"] = 142.941,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 49,
["time"] = 142.942,
["minTime"] = 142.942,
["maxTime"] = 142.942,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 50,
["time"] = 144.866,
["minTime"] = 144.866,
["maxTime"] = 144.866,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 51,
["time"] = 144.949,
["minTime"] = 144.949,
["maxTime"] = 144.949,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 52,
["time"] = 145.452,
["minTime"] = 145.452,
["maxTime"] = 145.452,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 3,
["time"] = 145.4565,
["minTime"] = 145.202,
["maxTime"] = 147.619,
["sampleCount"] = 6
},
{
["npcId"] = 72947,
["spellId"] = 148301,
["name"] = "Bombard",
["occurrence"] = 1,
["time"] = 146.4575,
["minTime"] = 141.019,
["maxTime"] = 151.896,
["sampleCount"] = 2
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 3,
["time"] = 146.6445,
["minTime"] = 146.07,
["maxTime"] = 160.489,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 26,
["time"] = 147.294,
["minTime"] = 130.637,
["maxTime"] = 270.185,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 4,
["time"] = 147.439,
["minTime"] = 25.046,
["maxTime"] = 293.179,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 53,
["time"] = 149.469,
["minTime"] = 149.469,
["maxTime"] = 149.469,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 48,
["time"] = 149.709,
["minTime"] = 149.709,
["maxTime"] = 149.709,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 49,
["time"] = 149.71,
["minTime"] = 149.71,
["maxTime"] = 149.71,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 50,
["time"] = 151.337,
["minTime"] = 151.337,
["maxTime"] = 151.337,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 54,
["time"] = 151.472,
["minTime"] = 151.472,
["maxTime"] = 151.472,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 3,
["time"] = 152.441,
["minTime"] = 137.532,
["maxTime"] = 158.941,
["sampleCount"] = 4
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 51,
["time"] = 152.549,
["minTime"] = 152.549,
["maxTime"] = 152.549,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 55,
["time"] = 154.725,
["minTime"] = 154.725,
["maxTime"] = 154.725,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147711,
["name"] = "Curse of Venom",
["occurrence"] = 1,
["time"] = 154.899,
["minTime"] = 131.864,
["maxTime"] = 165.396,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 56,
["time"] = 154.976,
["minTime"] = 154.976,
["maxTime"] = 154.976,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 57,
["time"] = 155.653,
["minTime"] = 155.653,
["maxTime"] = 155.653,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 52,
["time"] = 156.533,
["minTime"] = 156.533,
["maxTime"] = 156.533,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 53,
["time"] = 156.535,
["minTime"] = 156.535,
["maxTime"] = 156.535,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 4,
["time"] = 156.9295,
["minTime"] = 145.388,
["maxTime"] = 158.977,
["sampleCount"] = 4
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 5,
["time"] = 157.34,
["minTime"] = 156.743,
["maxTime"] = 158.978,
["sampleCount"] = 3
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 3,
["time"] = 157.405,
["minTime"] = 75.15,
["maxTime"] = 279.649,
["sampleCount"] = 4
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 4,
["time"] = 157.737,
["minTime"] = 146.264,
["maxTime"] = 160.49,
["sampleCount"] = 5
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 1,
["time"] = 158.156,
["minTime"] = 135.104,
["maxTime"] = 168.625,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 58,
["time"] = 159.217,
["minTime"] = 159.217,
["maxTime"] = 159.217,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 4,
["time"] = 159.88,
["minTime"] = 146.026,
["maxTime"] = 178.343,
["sampleCount"] = 6
},
{
["npcId"] = 72947,
["spellId"] = 148301,
["name"] = "Bombard",
["occurrence"] = 2,
["time"] = 160.013,
["minTime"] = 160.013,
["maxTime"] = 160.013,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 54,
["time"] = 161.374,
["minTime"] = 161.374,
["maxTime"] = 161.374,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 2,
["time"] = 161.406,
["minTime"] = 139.571,
["maxTime"] = 171.887,
["sampleCount"] = 7
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 5,
["time"] = 161.421,
["minTime"] = 151.74,
["maxTime"] = 171.102,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 59,
["time"] = 162.562,
["minTime"] = 162.562,
["maxTime"] = 162.562,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 6,
["time"] = 162.6835,
["minTime"] = 156.744,
["maxTime"] = 168.623,
["sampleCount"] = 2
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 3,
["time"] = 164.622,
["minTime"] = 142.787,
["maxTime"] = 175.127,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 55,
["time"] = 164.624,
["minTime"] = 164.624,
["maxTime"] = 164.624,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 60,
["time"] = 165.271,
["minTime"] = 165.271,
["maxTime"] = 165.271,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 61,
["time"] = 166.137,
["minTime"] = 166.137,
["maxTime"] = 166.137,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 8,
["time"] = 168.098,
["minTime"] = 168.098,
["maxTime"] = 168.098,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 7,
["time"] = 168.3605,
["minTime"] = 168.097,
["maxTime"] = 168.624,
["sampleCount"] = 2
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 5,
["time"] = 169.369,
["minTime"] = 169.098,
["maxTime"] = 169.64,
["sampleCount"] = 2
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 7,
["time"] = 170.2,
["minTime"] = 45.689,
["maxTime"] = 291.773,
["sampleCount"] = 4
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 56,
["time"] = 171.124,
["minTime"] = 171.124,
["maxTime"] = 171.124,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 57,
["time"] = 171.125,
["minTime"] = 171.125,
["maxTime"] = 171.125,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 58,
["time"] = 172.735,
["minTime"] = 172.735,
["maxTime"] = 172.735,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 62,
["time"] = 175.481,
["minTime"] = 175.481,
["maxTime"] = 175.481,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 59,
["time"] = 175.649,
["minTime"] = 175.649,
["maxTime"] = 175.649,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 63,
["time"] = 175.757,
["minTime"] = 175.757,
["maxTime"] = 175.757,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 64,
["time"] = 177.156,
["minTime"] = 177.156,
["maxTime"] = 177.156,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 65,
["time"] = 180.113,
["minTime"] = 180.113,
["maxTime"] = 180.113,
["sampleCount"] = 1
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 1,
["time"] = 182.397,
["minTime"] = 181.497,
["maxTime"] = 188.066,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 66,
["time"] = 182.523,
["minTime"] = 182.523,
["maxTime"] = 182.523,
["sampleCount"] = 1
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 2,
["time"] = 183.4885,
["minTime"] = 182.832,
["maxTime"] = 183.57,
["sampleCount"] = 4
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 4,
["time"] = 185.6635,
["minTime"] = 148.351,
["maxTime"] = 271.97,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 67,
["time"] = 188.98,
["minTime"] = 188.98,
["maxTime"] = 188.98,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 15,
["time"] = 198.6165,
["minTime"] = 91.769,
["maxTime"] = 279.176,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 16,
["time"] = 198.6655,
["minTime"] = 94.995,
["maxTime"] = 282.405,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 24,
["time"] = 201.11,
["minTime"] = 128.967,
["maxTime"] = 273.253,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 6,
["time"] = 201.2365,
["minTime"] = 38.363,
["maxTime"] = 282.277,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 19,
["time"] = 201.7035,
["minTime"] = 120.964,
["maxTime"] = 286.687,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 21,
["time"] = 201.794,
["minTime"] = 124.486,
["maxTime"] = 278.708,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 25,
["time"] = 201.9215,
["minTime"] = 128.968,
["maxTime"] = 274.875,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 17,
["time"] = 202.0215,
["minTime"] = 118.956,
["maxTime"] = 288.874,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 20,
["time"] = 202.2745,
["minTime"] = 124.166,
["maxTime"] = 286.711,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 22,
["time"] = 203.3735,
["minTime"] = 124.534,
["maxTime"] = 278.85,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 23,
["time"] = 203.487,
["minTime"] = 127.5,
["maxTime"] = 280.752,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 26,
["time"] = 203.53,
["minTime"] = 130.569,
["maxTime"] = 276.491,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 27,
["time"] = 205.152,
["minTime"] = 132.2,
["maxTime"] = 278.104,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 24,
["time"] = 205.402,
["minTime"] = 127.654,
["maxTime"] = 284.247,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 25,
["time"] = 206.6085,
["minTime"] = 127.682,
["maxTime"] = 290.483,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 28,
["time"] = 207.574,
["minTime"] = 135.425,
["maxTime"] = 279.723,
["sampleCount"] = 2
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 3,
["time"] = 208.945,
["minTime"] = 208.945,
["maxTime"] = 208.945,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 29,
["time"] = 209.1895,
["minTime"] = 138.655,
["maxTime"] = 279.724,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 6,
["time"] = 221.1745,
["minTime"] = 41.375,
["maxTime"] = 294.439,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 4,
["time"] = 229.586,
["minTime"] = 229.586,
["maxTime"] = 229.586,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 4,
["time"] = 229.587,
["minTime"] = 229.587,
["maxTime"] = 229.587,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 1,
["time"] = 231.829,
["minTime"] = 68.293,
["maxTime"] = 252.253,
["sampleCount"] = 5
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 1,
["time"] = 231.83,
["minTime"] = 68.294,
["maxTime"] = 252.253,
["sampleCount"] = 5
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 5,
["time"] = 232.017,
["minTime"] = 232.017,
["maxTime"] = 232.017,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 5,
["time"] = 232.018,
["minTime"] = 232.018,
["maxTime"] = 232.018,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 60,
["time"] = 234.247,
["minTime"] = 234.247,
["maxTime"] = 234.247,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 1,
["time"] = 235.592,
["minTime"] = 232.667,
["maxTime"] = 236.662,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 6,
["time"] = 237.273,
["minTime"] = 237.273,
["maxTime"] = 237.273,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 6,
["time"] = 237.274,
["minTime"] = 237.274,
["maxTime"] = 237.274,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 68,
["time"] = 237.632,
["minTime"] = 237.632,
["maxTime"] = 237.632,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 5,
["time"] = 238.124,
["minTime"] = 35.148,
["maxTime"] = 296.014,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 61,
["time"] = 243.585,
["minTime"] = 243.585,
["maxTime"] = 243.585,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 2,
["time"] = 243.683,
["minTime"] = 240.788,
["maxTime"] = 244.762,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 7,
["time"] = 244.098,
["minTime"] = 244.098,
["maxTime"] = 244.098,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 7,
["time"] = 244.099,
["minTime"] = 244.099,
["maxTime"] = 244.099,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 69,
["time"] = 245.082,
["minTime"] = 245.082,
["maxTime"] = 245.082,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146769,
["name"] = "Crusher's Call",
["occurrence"] = 1,
["time"] = 245.2525,
["minTime"] = 242.418,
["maxTime"] = 246.37,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 146753,
["name"] = "Healing Tide Totem",
["occurrence"] = 2,
["time"] = 248.0315,
["minTime"] = 244.598,
["maxTime"] = 249.254,
["sampleCount"] = 6
},
{
["npcId"] = 72355,
["spellId"] = 146848,
["name"] = "Skull Cracker",
["occurrence"] = 1,
["time"] = 249.7295,
["minTime"] = 245.415,
["maxTime"] = 250.881,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 146757,
["name"] = "Chain Heal",
["occurrence"] = 2,
["time"] = 250.827,
["minTime"] = 250.827,
["maxTime"] = 250.827,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 4,
["time"] = 251.642,
["minTime"] = 217.159,
["maxTime"] = 286.125,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 62,
["time"] = 252.061,
["minTime"] = 252.061,
["maxTime"] = 252.061,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 70,
["time"] = 253.571,
["minTime"] = 253.571,
["maxTime"] = 253.571,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 3,
["time"] = 255.018,
["minTime"] = 251.599,
["maxTime"] = 257.347,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 8,
["time"] = 261.136,
["minTime"] = 261.136,
["maxTime"] = 261.136,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 8,
["time"] = 261.137,
["minTime"] = 261.137,
["maxTime"] = 261.137,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 63,
["time"] = 261.364,
["minTime"] = 261.364,
["maxTime"] = 261.364,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 71,
["time"] = 262.86,
["minTime"] = 262.86,
["maxTime"] = 262.86,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 4,
["time"] = 263.768,
["minTime"] = 258.612,
["maxTime"] = 265.615,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 7,
["time"] = 265.805,
["minTime"] = 49.375,
["maxTime"] = 298.994,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 7,
["time"] = 266.682,
["minTime"] = 44.845,
["maxTime"] = 297.141,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 19,
["time"] = 266.843,
["minTime"] = 122.497,
["maxTime"] = 269.173,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 20,
["time"] = 266.844,
["minTime"] = 122.498,
["maxTime"] = 273.612,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 21,
["time"] = 267.331,
["minTime"] = 125.72,
["maxTime"] = 276.862,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 64,
["time"] = 267.499,
["minTime"] = 267.499,
["maxTime"] = 267.499,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 9,
["time"] = 268.161,
["minTime"] = 268.161,
["maxTime"] = 268.161,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 9,
["time"] = 268.162,
["minTime"] = 268.162,
["maxTime"] = 268.162,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 27,
["time"] = 268.223,
["minTime"] = 130.945,
["maxTime"] = 270.186,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 28,
["time"] = 268.264,
["minTime"] = 132.387,
["maxTime"] = 271.546,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 29,
["time"] = 268.556,
["minTime"] = 133.844,
["maxTime"] = 275.556,
["sampleCount"] = 3
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 10,
["time"] = 269.797,
["minTime"] = 269.797,
["maxTime"] = 269.797,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 10,
["time"] = 269.798,
["minTime"] = 269.798,
["maxTime"] = 269.798,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 22,
["time"] = 270.02,
["minTime"] = 125.721,
["maxTime"] = 284.982,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 72,
["time"] = 270.506,
["minTime"] = 270.506,
["maxTime"] = 270.506,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 9,
["time"] = 270.874,
["minTime"] = 58.185,
["maxTime"] = 305.198,
["sampleCount"] = 4
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 11,
["time"] = 271.42,
["minTime"] = 271.42,
["maxTime"] = 271.42,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 11,
["time"] = 271.421,
["minTime"] = 271.421,
["maxTime"] = 271.421,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 23,
["time"] = 271.633,
["minTime"] = 125.722,
["maxTime"] = 288.603,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 30,
["time"] = 271.712,
["minTime"] = 136.954,
["maxTime"] = 278.847,
["sampleCount"] = 3
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 5,
["time"] = 271.836,
["minTime"] = 270.512,
["maxTime"] = 273.342,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 31,
["time"] = 271.876,
["minTime"] = 140.355,
["maxTime"] = 278.984,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 8,
["time"] = 271.8925,
["minTime"] = 51.34,
["maxTime"] = 302.015,
["sampleCount"] = 4
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 12,
["time"] = 273.027,
["minTime"] = 273.027,
["maxTime"] = 273.027,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 12,
["time"] = 273.028,
["minTime"] = 273.028,
["maxTime"] = 273.028,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 34,
["time"] = 273.225,
["minTime"] = 271.31,
["maxTime"] = 275.14,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 32,
["time"] = 273.306,
["minTime"] = 140.548,
["maxTime"] = 280.449,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 273.433,
["minTime"] = 270.982,
["maxTime"] = 275.884,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 34,
["time"] = 273.5,
["minTime"] = 273.5,
["maxTime"] = 273.5,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 5,
["time"] = 273.532,
["minTime"] = 158.46,
["maxTime"] = 282.88,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 35,
["time"] = 274.0205,
["minTime"] = 271.922,
["maxTime"] = 276.119,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 36,
["time"] = 274.2755,
["minTime"] = 272.047,
["maxTime"] = 276.504,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 13,
["time"] = 274.68,
["minTime"] = 274.68,
["maxTime"] = 274.68,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 13,
["time"] = 274.681,
["minTime"] = 274.681,
["maxTime"] = 274.681,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 33,
["time"] = 274.716,
["minTime"] = 140.613,
["maxTime"] = 287.126,
["sampleCount"] = 3
},
{
["npcId"] = 72355,
["spellId"] = 146769,
["name"] = "Crusher's Call",
["occurrence"] = 2,
["time"] = 275.367,
["minTime"] = 274.942,
["maxTime"] = 276.707,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 37,
["time"] = 275.6745,
["minTime"] = 274.844,
["maxTime"] = 276.505,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 1,
["time"] = 275.88,
["minTime"] = 265.145,
["maxTime"] = 278.396,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 14,
["time"] = 276.284,
["minTime"] = 276.284,
["maxTime"] = 276.284,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 14,
["time"] = 276.285,
["minTime"] = 276.285,
["maxTime"] = 276.285,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 30,
["time"] = 276.6345,
["minTime"] = 270.305,
["maxTime"] = 282.964,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 38,
["time"] = 276.735,
["minTime"] = 275.51,
["maxTime"] = 277.96,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 35,
["time"] = 276.754,
["minTime"] = 276.754,
["maxTime"] = 276.754,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 36,
["time"] = 276.755,
["minTime"] = 276.755,
["maxTime"] = 276.755,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 37,
["time"] = 276.756,
["minTime"] = 276.756,
["maxTime"] = 276.756,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 39,
["time"] = 276.8785,
["minTime"] = 275.595,
["maxTime"] = 278.162,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 277.179,
["minTime"] = 139.093,
["maxTime"] = 287.464,
["sampleCount"] = 5
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 2,
["time"] = 277.1965,
["minTime"] = 268.279,
["maxTime"] = 280.005,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 65,
["time"] = 277.257,
["minTime"] = 277.257,
["maxTime"] = 277.257,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 277.2865,
["minTime"] = 275.885,
["maxTime"] = 278.688,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 15,
["time"] = 277.91,
["minTime"] = 277.91,
["maxTime"] = 277.91,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 15,
["time"] = 277.91,
["minTime"] = 277.91,
["maxTime"] = 277.91,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 278.135,
["minTime"] = 147.202,
["maxTime"] = 295.573,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 31,
["time"] = 278.2465,
["minTime"] = 270.306,
["maxTime"] = 286.187,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 3,
["time"] = 279.0165,
["minTime"] = 269.9,
["maxTime"] = 282.567,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 40,
["time"] = 279.06,
["minTime"] = 278.463,
["maxTime"] = 279.657,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 16,
["time"] = 279.526,
["minTime"] = 279.526,
["maxTime"] = 279.526,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 16,
["time"] = 279.527,
["minTime"] = 279.527,
["maxTime"] = 279.527,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146848,
["name"] = "Skull Cracker",
["occurrence"] = 2,
["time"] = 279.722,
["minTime"] = 277.946,
["maxTime"] = 279.871,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 32,
["time"] = 279.875,
["minTime"] = 270.308,
["maxTime"] = 289.442,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 41,
["time"] = 279.919,
["minTime"] = 278.625,
["maxTime"] = 281.213,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 38,
["time"] = 279.979,
["minTime"] = 279.979,
["maxTime"] = 279.979,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 39,
["time"] = 279.98,
["minTime"] = 279.98,
["maxTime"] = 279.98,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 40,
["time"] = 279.981,
["minTime"] = 279.981,
["maxTime"] = 279.981,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 42,
["time"] = 280.136,
["minTime"] = 278.71,
["maxTime"] = 281.562,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 4,
["time"] = 280.4445,
["minTime"] = 271.519,
["maxTime"] = 284.185,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 17,
["time"] = 281.153,
["minTime"] = 281.153,
["maxTime"] = 281.153,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 17,
["time"] = 281.153,
["minTime"] = 281.153,
["maxTime"] = 281.153,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 5,
["time"] = 282.2625,
["minTime"] = 273.139,
["maxTime"] = 285.408,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 73,
["time"] = 282.269,
["minTime"] = 282.269,
["maxTime"] = 282.269,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 10,
["time"] = 282.378,
["minTime"] = 66.054,
["maxTime"] = 305.442,
["sampleCount"] = 3
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 18,
["time"] = 282.779,
["minTime"] = 282.779,
["maxTime"] = 282.779,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 18,
["time"] = 282.78,
["minTime"] = 282.78,
["maxTime"] = 282.78,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 41,
["time"] = 283.228,
["minTime"] = 283.228,
["maxTime"] = 283.228,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 42,
["time"] = 283.229,
["minTime"] = 283.229,
["maxTime"] = 283.229,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 43,
["time"] = 283.2365,
["minTime"] = 281.894,
["maxTime"] = 284.579,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 283.752,
["minTime"] = 280.313,
["maxTime"] = 287.191,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 6,
["time"] = 283.8915,
["minTime"] = 274.757,
["maxTime"] = 287.019,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 33,
["time"] = 283.8925,
["minTime"] = 273.499,
["maxTime"] = 294.286,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 44,
["time"] = 284.689,
["minTime"] = 282.047,
["maxTime"] = 287.331,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 45,
["time"] = 284.75,
["minTime"] = 282.099,
["maxTime"] = 287.401,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 6,
["time"] = 285.059,
["minTime"] = 284.66,
["maxTime"] = 286.41,
["sampleCount"] = 3
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 1,
["time"] = 285.383,
["minTime"] = 281.611,
["maxTime"] = 297.106,
["sampleCount"] = 3
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 7,
["time"] = 285.709,
["minTime"] = 276.901,
["maxTime"] = 288.663,
["sampleCount"] = 4
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 8,
["time"] = 286.307,
["minTime"] = 278.52,
["maxTime"] = 290.264,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 43,
["time"] = 286.456,
["minTime"] = 286.456,
["maxTime"] = 286.456,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 46,
["time"] = 286.52,
["minTime"] = 285.027,
["maxTime"] = 288.013,
["sampleCount"] = 2
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 5,
["time"] = 288.004,
["minTime"] = 281.827,
["maxTime"] = 294.181,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 47,
["time"] = 288.3105,
["minTime"] = 285.208,
["maxTime"] = 291.413,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 49,
["time"] = 288.682,
["minTime"] = 288.682,
["maxTime"] = 288.682,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 6,
["time"] = 289.6255,
["minTime"] = 206.172,
["maxTime"] = 299.479,
["sampleCount"] = 4
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 2,
["time"] = 289.6585,
["minTime"] = 281.909,
["maxTime"] = 297.408,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 44,
["time"] = 289.686,
["minTime"] = 289.686,
["maxTime"] = 289.686,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 3,
["time"] = 289.971,
["minTime"] = 282.217,
["maxTime"] = 297.725,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 66,
["time"] = 290.267,
["minTime"] = 290.267,
["maxTime"] = 290.267,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 4,
["time"] = 290.2675,
["minTime"] = 282.523,
["maxTime"] = 298.012,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 67,
["time"] = 290.268,
["minTime"] = 290.268,
["maxTime"] = 290.268,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 5,
["time"] = 290.368,
["minTime"] = 282.618,
["maxTime"] = 298.118,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 74,
["time"] = 291.27,
["minTime"] = 291.27,
["maxTime"] = 291.27,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 50,
["time"] = 291.679,
["minTime"] = 291.679,
["maxTime"] = 291.679,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 48,
["time"] = 291.9975,
["minTime"] = 287.738,
["maxTime"] = 296.257,
["sampleCount"] = 2
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 8,
["time"] = 292.766,
["minTime"] = 47.298,
["maxTime"] = 301.499,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 45,
["time"] = 292.944,
["minTime"] = 292.944,
["maxTime"] = 292.944,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 8,
["time"] = 293.872,
["minTime"] = 52.347,
["maxTime"] = 303.518,
["sampleCount"] = 5
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 7,
["time"] = 294.5,
["minTime"] = 293.168,
["maxTime"] = 295.99,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 51,
["time"] = 295.128,
["minTime"] = 295.128,
["maxTime"] = 295.128,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 75,
["time"] = 295.307,
["minTime"] = 295.307,
["maxTime"] = 295.307,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 6,
["time"] = 295.509,
["minTime"] = 289.937,
["maxTime"] = 301.081,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 52,
["time"] = 295.717,
["minTime"] = 295.717,
["maxTime"] = 295.717,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 7,
["time"] = 296.389,
["minTime"] = 296.389,
["maxTime"] = 296.389,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 146757,
["name"] = "Chain Heal",
["occurrence"] = 3,
["time"] = 296.391,
["minTime"] = 296.391,
["maxTime"] = 296.391,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 68,
["time"] = 298.272,
["minTime"] = 298.272,
["maxTime"] = 298.272,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 9,
["time"] = 298.29,
["minTime"] = 54.237,
["maxTime"] = 307.374,
["sampleCount"] = 4
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 69,
["time"] = 299.894,
["minTime"] = 299.894,
["maxTime"] = 299.894,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 7,
["time"] = 300.3495,
["minTime"] = 296.389,
["maxTime"] = 304.31,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 19,
["time"] = 300.553,
["minTime"] = 300.553,
["maxTime"] = 300.553,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 19,
["time"] = 300.553,
["minTime"] = 300.553,
["maxTime"] = 300.553,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 76,
["time"] = 301.788,
["minTime"] = 301.788,
["maxTime"] = 301.788,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 20,
["time"] = 302.172,
["minTime"] = 302.172,
["maxTime"] = 302.172,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 20,
["time"] = 302.173,
["minTime"] = 302.173,
["maxTime"] = 302.173,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 77,
["time"] = 302.899,
["minTime"] = 302.899,
["maxTime"] = 302.899,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 21,
["time"] = 303.824,
["minTime"] = 303.824,
["maxTime"] = 303.824,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 21,
["time"] = 303.825,
["minTime"] = 303.825,
["maxTime"] = 303.825,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 8,
["time"] = 304.087,
["minTime"] = 304.087,
["maxTime"] = 304.087,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 9,
["time"] = 304.687,
["minTime"] = 304.687,
["maxTime"] = 304.687,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 70,
["time"] = 304.752,
["minTime"] = 304.752,
["maxTime"] = 304.752,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146769,
["name"] = "Crusher's Call",
["occurrence"] = 3,
["time"] = 305.709,
["minTime"] = 305.709,
["maxTime"] = 305.709,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 146753,
["name"] = "Healing Tide Totem",
["occurrence"] = 3,
["time"] = 305.71,
["minTime"] = 305.71,
["maxTime"] = 305.71,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 71,
["time"] = 307.988,
["minTime"] = 307.988,
["maxTime"] = 307.988,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146848,
["name"] = "Skull Cracker",
["occurrence"] = 3,
["time"] = 308.716,
["minTime"] = 308.716,
["maxTime"] = 308.716,
["sampleCount"] = 1
}
}
},
[2] = {
["duration"] = 218.003,
["sourcePhaseID"] = 2,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 1,
["time"] = 1.627,
["minTime"] = 0.205,
["maxTime"] = 1.821,
["sampleCount"] = 3
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 1,
["time"] = 3.105,
["minTime"] = 3.105,
["maxTime"] = 3.105,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 1,
["time"] = 3.106,
["minTime"] = 3.106,
["maxTime"] = 3.106,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 1,
["time"] = 4.648,
["minTime"] = 0.155,
["maxTime"] = 156.622,
["sampleCount"] = 9
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 2,
["time"] = 6.699,
["minTime"] = 6.678,
["maxTime"] = 7.707,
["sampleCount"] = 3
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 1,
["time"] = 8.5755,
["minTime"] = 3.955,
["maxTime"] = 157.236,
["sampleCount"] = 10
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 1,
["time"] = 9.324,
["minTime"] = 8.317,
["maxTime"] = 9.912,
["sampleCount"] = 3
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 2,
["time"] = 9.325,
["minTime"] = 8.318,
["maxTime"] = 9.913,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 1,
["time"] = 9.42,
["minTime"] = 4.123,
["maxTime"] = 153.37,
["sampleCount"] = 9
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 1,
["time"] = 10.086,
["minTime"] = 0.327,
["maxTime"] = 26.076,
["sampleCount"] = 5
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 1,
["time"] = 10.326,
["minTime"] = 9.312,
["maxTime"] = 10.915,
["sampleCount"] = 3
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 1,
["time"] = 13.339,
["minTime"] = 1.976,
["maxTime"] = 26.076,
["sampleCount"] = 6
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 3,
["time"] = 17.917,
["minTime"] = 14.772,
["maxTime"] = 21.062,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 2,
["time"] = 19.856,
["minTime"] = 19.856,
["maxTime"] = 19.856,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 2,
["time"] = 19.857,
["minTime"] = 19.857,
["maxTime"] = 19.857,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 3,
["time"] = 20.657,
["minTime"] = 19.454,
["maxTime"] = 21.229,
["sampleCount"] = 3
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 4,
["time"] = 20.658,
["minTime"] = 19.651,
["maxTime"] = 21.23,
["sampleCount"] = 3
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 4,
["time"] = 21.163,
["minTime"] = 21.163,
["maxTime"] = 21.163,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 3,
["time"] = 21.487,
["minTime"] = 21.487,
["maxTime"] = 21.487,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 3,
["time"] = 21.488,
["minTime"] = 21.488,
["maxTime"] = 21.488,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 2,
["time"] = 21.664,
["minTime"] = 9.82,
["maxTime"] = 22.221,
["sampleCount"] = 3
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 3,
["time"] = 21.85,
["minTime"] = 20.982,
["maxTime"] = 22.718,
["sampleCount"] = 2
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 2,
["time"] = 22.9725,
["minTime"] = 13.679,
["maxTime"] = 173.301,
["sampleCount"] = 10
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 4,
["time"] = 23.131,
["minTime"] = 23.131,
["maxTime"] = 23.131,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 4,
["time"] = 23.132,
["minTime"] = 23.132,
["maxTime"] = 23.132,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 4,
["time"] = 24.462,
["minTime"] = 24.462,
["maxTime"] = 24.462,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 2,
["time"] = 24.717,
["minTime"] = 20.058,
["maxTime"] = 139.422,
["sampleCount"] = 5
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 5,
["time"] = 24.739,
["minTime"] = 24.739,
["maxTime"] = 24.739,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147711,
["name"] = "Curse of Venom",
["occurrence"] = 1,
["time"] = 25.526,
["minTime"] = 19.651,
["maxTime"] = 27.692,
["sampleCount"] = 3
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 1,
["time"] = 25.829,
["minTime"] = 1.55,
["maxTime"] = 30.944,
["sampleCount"] = 4
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 1,
["time"] = 25.991,
["minTime"] = 0.826,
["maxTime"] = 176.298,
["sampleCount"] = 9
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 2,
["time"] = 29.0725,
["minTime"] = 4.787,
["maxTime"] = 34.17,
["sampleCount"] = 4
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 3,
["time"] = 31.771,
["minTime"] = 26.732,
["maxTime"] = 183.808,
["sampleCount"] = 9
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 5,
["time"] = 32.565,
["minTime"] = 32.565,
["maxTime"] = 32.565,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 6,
["time"] = 32.566,
["minTime"] = 32.566,
["maxTime"] = 32.566,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 3,
["time"] = 35.25,
["minTime"] = 29.367,
["maxTime"] = 37.412,
["sampleCount"] = 3
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 4,
["time"] = 40.644,
["minTime"] = 40.644,
["maxTime"] = 40.644,
["sampleCount"] = 1
},
{
["npcId"] = 72947,
["spellId"] = 148301,
["name"] = "Bombard",
["occurrence"] = 1,
["time"] = 41.443,
["minTime"] = 40.126,
["maxTime"] = 42.76,
["sampleCount"] = 2
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 4,
["time"] = 42.613,
["minTime"] = 36.48,
["maxTime"] = 198.375,
["sampleCount"] = 9
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 1,
["time"] = 45.4455,
["minTime"] = 29.48,
["maxTime"] = 45.889,
["sampleCount"] = 4
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 2,
["time"] = 47.0635,
["minTime"] = 29.481,
["maxTime"] = 47.507,
["sampleCount"] = 4
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 5,
["time"] = 50.719,
["minTime"] = 46.196,
["maxTime"] = 208.077,
["sampleCount"] = 7
},
{
["npcId"] = 72947,
["spellId"] = 148301,
["name"] = "Bombard",
["occurrence"] = 2,
["time"] = 50.849,
["minTime"] = 50.849,
["maxTime"] = 50.849,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 3,
["time"] = 63.324,
["minTime"] = 63.324,
["maxTime"] = 63.324,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 2,
["time"] = 76.6335,
["minTime"] = 9.606,
["maxTime"] = 145.905,
["sampleCount"] = 4
},
{
["npcId"] = 72947,
["spellId"] = 148302,
["name"] = "Bombard",
["occurrence"] = 1,
["time"] = 79.9055,
["minTime"] = 8.76,
["maxTime"] = 151.051,
["sampleCount"] = 2
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 3,
["time"] = 84.036,
["minTime"] = 16.575,
["maxTime"] = 151.497,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 1,
["time"] = 88.9275,
["minTime"] = 4.626,
["maxTime"] = 100.566,
["sampleCount"] = 6
},
{
["npcId"] = 72355,
["spellId"] = 146769,
["name"] = "Crusher's Call",
["occurrence"] = 1,
["time"] = 98.643,
["minTime"] = 6.252,
["maxTime"] = 110.289,
["sampleCount"] = 6
},
{
["npcId"] = 72958,
["spellId"] = 146753,
["name"] = "Healing Tide Totem",
["occurrence"] = 1,
["time"] = 102.856,
["minTime"] = 93.806,
["maxTime"] = 111.906,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 2,
["time"] = 105.088,
["minTime"] = 13.68,
["maxTime"] = 108.675,
["sampleCount"] = 5
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 2,
["time"] = 105.816,
["minTime"] = 4.178,
["maxTime"] = 155.474,
["sampleCount"] = 5
},
{
["npcId"] = 72355,
["spellId"] = 146848,
["name"] = "Skull Cracker",
["occurrence"] = 1,
["time"] = 109.725,
["minTime"] = 29.662,
["maxTime"] = 114.785,
["sampleCount"] = 5
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 3,
["time"] = 116.421,
["minTime"] = 21.778,
["maxTime"] = 119.982,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 119.5305,
["minTime"] = 4.524,
["maxTime"] = 123.868,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 121.358,
["minTime"] = 117.145,
["maxTime"] = 134.972,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 121.359,
["minTime"] = 117.146,
["maxTime"] = 134.994,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 122.412,
["minTime"] = 118.676,
["maxTime"] = 136.031,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 122.749,
["minTime"] = 118.859,
["maxTime"] = 136.723,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 125.4205,
["minTime"] = 117.238,
["maxTime"] = 136.106,
["sampleCount"] = 4
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 4,
["time"] = 125.4585,
["minTime"] = 36.383,
["maxTime"] = 128.076,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 127.2915,
["minTime"] = 122.425,
["maxTime"] = 137.164,
["sampleCount"] = 4
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 1,
["time"] = 128.006,
["minTime"] = 124.352,
["maxTime"] = 140.834,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 129.54,
["minTime"] = 129.54,
["maxTime"] = 129.54,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 129.685,
["minTime"] = 120.677,
["maxTime"] = 139.285,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 129.694,
["minTime"] = 125.376,
["maxTime"] = 140.951,
["sampleCount"] = 4
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 2,
["time"] = 129.7005,
["minTime"] = 126.323,
["maxTime"] = 142.47,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 129.818,
["minTime"] = 4.202,
["maxTime"] = 139.84,
["sampleCount"] = 3
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 3,
["time"] = 131.319,
["minTime"] = 127.968,
["maxTime"] = 144.086,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 132.774,
["minTime"] = 132.774,
["maxTime"] = 132.774,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 133.1145,
["minTime"] = 123.48,
["maxTime"] = 143.244,
["sampleCount"] = 4
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 4,
["time"] = 133.1405,
["minTime"] = 129.565,
["maxTime"] = 145.687,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 133.189,
["minTime"] = 133.189,
["maxTime"] = 133.189,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 5,
["time"] = 134.557,
["minTime"] = 131.177,
["maxTime"] = 147.312,
["sampleCount"] = 4
},
{
["npcId"] = 73530,
["spellId"] = 148243,
["name"] = "Fixate",
["occurrence"] = 3,
["time"] = 134.607,
["minTime"] = 118.463,
["maxTime"] = 150.751,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 5,
["time"] = 135.1695,
["minTime"] = 134.497,
["maxTime"] = 135.842,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 136.011,
["minTime"] = 136.011,
["maxTime"] = 136.011,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 6,
["time"] = 136.1705,
["minTime"] = 132.79,
["maxTime"] = 148.921,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 136.409,
["minTime"] = 136.409,
["maxTime"] = 136.409,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 2,
["time"] = 137.785,
["minTime"] = 9.509,
["maxTime"] = 159.951,
["sampleCount"] = 6
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 7,
["time"] = 137.81,
["minTime"] = 134.414,
["maxTime"] = 150.54,
["sampleCount"] = 4
},
{
["npcId"] = 72355,
["spellId"] = 146769,
["name"] = "Crusher's Call",
["occurrence"] = 2,
["time"] = 138.4105,
["minTime"] = 137.445,
["maxTime"] = 139.376,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 138.99,
["minTime"] = 125.542,
["maxTime"] = 141.166,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 13,
["time"] = 139.645,
["minTime"] = 139.645,
["maxTime"] = 139.645,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 140.689,
["minTime"] = 127.992,
["maxTime"] = 141.217,
["sampleCount"] = 4
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 1,
["time"] = 140.886,
["minTime"] = 140.886,
["maxTime"] = 140.886,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 3,
["time"] = 141.168,
["minTime"] = 10.508,
["maxTime"] = 162.957,
["sampleCount"] = 5
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 2,
["time"] = 141.184,
["minTime"] = 141.184,
["maxTime"] = 141.184,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 141.4675,
["minTime"] = 134.465,
["maxTime"] = 148.47,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 15,
["time"] = 141.65,
["minTime"] = 141.65,
["maxTime"] = 141.65,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146848,
["name"] = "Skull Cracker",
["occurrence"] = 2,
["time"] = 142.15,
["minTime"] = 141.94,
["maxTime"] = 142.36,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 142.63,
["minTime"] = 126.31,
["maxTime"] = 146.476,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 14,
["time"] = 142.879,
["minTime"] = 142.879,
["maxTime"] = 142.879,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 143.425,
["minTime"] = 135.281,
["maxTime"] = 151.569,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 143.76,
["minTime"] = 139.841,
["maxTime"] = 151.108,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 144.219,
["minTime"] = 128.634,
["maxTime"] = 144.89,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 144.466,
["minTime"] = 131.509,
["maxTime"] = 145.179,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 144.625,
["minTime"] = 129.04,
["maxTime"] = 149.624,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 16,
["time"] = 144.804,
["minTime"] = 144.804,
["maxTime"] = 144.804,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 13,
["time"] = 146.0875,
["minTime"] = 137.686,
["maxTime"] = 154.489,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 14,
["time"] = 146.5795,
["minTime"] = 138.334,
["maxTime"] = 154.825,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 8,
["time"] = 146.664,
["minTime"] = 141.164,
["maxTime"] = 152.164,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 147.759,
["minTime"] = 126.702,
["maxTime"] = 152.937,
["sampleCount"] = 3
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 6,
["time"] = 148.077,
["minTime"] = 147.141,
["maxTime"] = 149.013,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 149.055,
["minTime"] = 143.761,
["maxTime"] = 154.349,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 3,
["time"] = 151.432,
["minTime"] = 17.584,
["maxTime"] = 164.406,
["sampleCount"] = 5
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 7,
["time"] = 154.42,
["minTime"] = 154.42,
["maxTime"] = 154.42,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 5,
["time"] = 156.04,
["minTime"] = 17.794,
["maxTime"] = 177.974,
["sampleCount"] = 4
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 4,
["time"] = 156.891,
["minTime"] = 12.586,
["maxTime"] = 171.687,
["sampleCount"] = 5
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 7,
["time"] = 157.114,
["minTime"] = 157.114,
["maxTime"] = 157.114,
["sampleCount"] = 1
},
{
["npcId"] = 73530,
["spellId"] = 148025,
["name"] = "Dragon's Cleave",
["occurrence"] = 4,
["time"] = 158.858,
["minTime"] = 158.858,
["maxTime"] = 158.858,
["sampleCount"] = 1
},
{
["npcId"] = 72947,
["spellId"] = 148302,
["name"] = "Bombard",
["occurrence"] = 2,
["time"] = 159.138,
["minTime"] = 159.138,
["maxTime"] = 159.138,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 4,
["time"] = 159.511,
["minTime"] = 158.606,
["maxTime"] = 180.962,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 5,
["time"] = 166.166,
["minTime"] = 166.166,
["maxTime"] = 166.166,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 6,
["time"] = 167.427,
["minTime"] = 147.698,
["maxTime"] = 187.156,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 6,
["time"] = 175.475,
["minTime"] = 175.475,
["maxTime"] = 175.475,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 2,
["time"] = 191.308,
["minTime"] = 31.6,
["maxTime"] = 196.68,
["sampleCount"] = 5
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 6,
["time"] = 202.238,
["minTime"] = 55.934,
["maxTime"] = 217.785,
["sampleCount"] = 5
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 7,
["time"] = 210.817,
["minTime"] = 210.817,
["maxTime"] = 210.817,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "f921eec2a6b55e728afcdfaa9487f5fe58e188146b2637497f35d1ff72b6f959",
["hotfix"] = {

}
} end
