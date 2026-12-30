-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1606] = private.BossTimings[1606] or {}
private.BossTimings[1606]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 5,
["captureDigest"] = "bc5683b9a4506d223c13f3dbe2ea9c59029291e22e3b43e10a0870a95bbe7ef6",
["stages"] = {
[1] = {
["duration"] = 133.293,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 1,
["time"] = 6.143,
["minTime"] = 5.049,
["maxTime"] = 6.553,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 1,
["time"] = 7.721,
["minTime"] = 6.539,
["maxTime"] = 8.078,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 2,
["time"] = 12.914,
["minTime"] = 11.121,
["maxTime"] = 16.06,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144288,
["name"] = "Poisonmist Totem",
["occurrence"] = 1,
["time"] = 14.172,
["minTime"] = 11.215,
["maxTime"] = 18.15,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144288,
["name"] = "Poisonmist Totem",
["occurrence"] = 1,
["time"] = 14.233,
["minTime"] = 11.217,
["maxTime"] = 18.157,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 2,
["time"] = 16.059,
["minTime"] = 13.474,
["maxTime"] = 19.167,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 1,
["time"] = 16.164,
["minTime"] = 13.228,
["maxTime"] = 20.145,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 1,
["time"] = 17.777,
["minTime"] = 14.841,
["maxTime"] = 21.36,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 3,
["time"] = 19.382,
["minTime"] = 16.381,
["maxTime"] = 22.541,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 3,
["time"] = 24.159,
["minTime"] = 21.134,
["maxTime"] = 41.585,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 4,
["time"] = 25.881,
["minTime"] = 22.461,
["maxTime"] = 32.198,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144289,
["name"] = "Foulstream Totem",
["occurrence"] = 1,
["time"] = 29.019,
["minTime"] = 23.874,
["maxTime"] = 35.539,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144289,
["name"] = "Foulstream Totem",
["occurrence"] = 1,
["time"] = 29.024,
["minTime"] = 23.883,
["maxTime"] = 35.544,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 1,
["time"] = 31.986,
["minTime"] = 26.884,
["maxTime"] = 38.544,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 1,
["time"] = 33.563,
["minTime"] = 28.511,
["maxTime"] = 40.16,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 5,
["time"] = 33.603,
["minTime"] = 30.73,
["maxTime"] = 38.69,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 6,
["time"] = 39.682,
["minTime"] = 36.789,
["maxTime"] = 48.422,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 4,
["time"] = 40.114,
["minTime"] = 28.821,
["maxTime"] = 51.318,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144290,
["name"] = "Ashflare Totem",
["occurrence"] = 1,
["time"] = 46.909,
["minTime"] = 35.217,
["maxTime"] = 56.585,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144290,
["name"] = "Ashflare Totem",
["occurrence"] = 1,
["time"] = 46.912,
["minTime"] = 35.243,
["maxTime"] = 56.614,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 7,
["time"] = 48.178,
["minTime"] = 43.661,
["maxTime"] = 55.105,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 2,
["time"] = 48.658,
["minTime"] = 45.39,
["maxTime"] = 53.736,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 2,
["time"] = 50.281,
["minTime"] = 47.011,
["maxTime"] = 53.737,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144070,
["name"] = "Ashen Wall",
["occurrence"] = 1,
["time"] = 50.821,
["minTime"] = 37.228,
["maxTime"] = 58.59,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 5,
["time"] = 51.549,
["minTime"] = 42.217,
["maxTime"] = 59.411,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143973,
["name"] = "Falling Ash",
["occurrence"] = 1,
["time"] = 52.449,
["minTime"] = 38.84,
["maxTime"] = 60.215,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 8,
["time"] = 54.807,
["minTime"] = 50.168,
["maxTime"] = 61.584,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 6,
["time"] = 59.642,
["minTime"] = 54.778,
["maxTime"] = 75.589,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 9,
["time"] = 61.444,
["minTime"] = 56.221,
["maxTime"] = 70.88,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 2,
["time"] = 65.934,
["minTime"] = 60.922,
["maxTime"] = 72.557,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 2,
["time"] = 67.569,
["minTime"] = 62.526,
["maxTime"] = 74.191,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 10,
["time"] = 69.17,
["minTime"] = 62.7,
["maxTime"] = 78.983,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 7,
["time"] = 75.425,
["minTime"] = 62.864,
["maxTime"] = 86.642,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 11,
["time"] = 75.853,
["minTime"] = 69.168,
["maxTime"] = 87.505,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 3,
["time"] = 81.09,
["minTime"] = 77.703,
["maxTime"] = 86.133,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 3,
["time"] = 82.788,
["minTime"] = 79.376,
["maxTime"] = 93.536,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144070,
["name"] = "Ashen Wall",
["occurrence"] = 2,
["time"] = 84.183,
["minTime"] = 69.631,
["maxTime"] = 90.983,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 8,
["time"] = 85.384,
["minTime"] = 75.809,
["maxTime"] = 93.121,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 12,
["time"] = 85.734,
["minTime"] = 75.642,
["maxTime"] = 95.151,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143973,
["name"] = "Falling Ash",
["occurrence"] = 2,
["time"] = 85.796,
["minTime"] = 72.866,
["maxTime"] = 92.586,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144302,
["name"] = "Bloodlust",
["occurrence"] = 1,
["time"] = 88.572,
["minTime"] = 69.374,
["maxTime"] = 95.562,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 13,
["time"] = 92.21,
["minTime"] = 83.733,
["maxTime"] = 101.633,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 9,
["time"] = 93.523,
["minTime"] = 88.397,
["maxTime"] = 107.69,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 3,
["time"] = 99.29,
["minTime"] = 94.302,
["maxTime"] = 105.961,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 14,
["time"] = 100.052,
["minTime"] = 90.196,
["maxTime"] = 108.122,
["sampleCount"] = 25
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 3,
["time"] = 100.98,
["minTime"] = 95.923,
["maxTime"] = 107.612,
["sampleCount"] = 25
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 15,
["time"] = 106.514,
["minTime"] = 96.67,
["maxTime"] = 116.183,
["sampleCount"] = 23
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 10,
["time"] = 109.495,
["minTime"] = 94.876,
["maxTime"] = 114.595,
["sampleCount"] = 24
},
{
["npcId"] = 71859,
["spellId"] = 144089,
["name"] = "Toxic Mist",
["occurrence"] = 4,
["time"] = 113.1055,
["minTime"] = 109.759,
["maxTime"] = 118.151,
["sampleCount"] = 24
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 16,
["time"] = 113.244,
["minTime"] = 103.136,
["maxTime"] = 122.663,
["sampleCount"] = 23
},
{
["npcId"] = 71858,
["spellId"] = 144005,
["name"] = "Toxic Storm",
["occurrence"] = 4,
["time"] = 114.898,
["minTime"] = 111.378,
["maxTime"] = 121.149,
["sampleCount"] = 22
},
{
["npcId"] = 71859,
["spellId"] = 144070,
["name"] = "Ashen Wall",
["occurrence"] = 3,
["time"] = 116.3675,
["minTime"] = 101.616,
["maxTime"] = 123.008,
["sampleCount"] = 24
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 11,
["time"] = 117.633,
["minTime"] = 107.662,
["maxTime"] = 120.998,
["sampleCount"] = 21
},
{
["npcId"] = 71858,
["spellId"] = 143973,
["name"] = "Falling Ash",
["occurrence"] = 3,
["time"] = 117.9825,
["minTime"] = 106.484,
["maxTime"] = 124.644,
["sampleCount"] = 24
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 17,
["time"] = 119.591,
["minTime"] = 109.659,
["maxTime"] = 126.01,
["sampleCount"] = 19
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 18,
["time"] = 123.6615,
["minTime"] = 116.642,
["maxTime"] = 131.267,
["sampleCount"] = 16
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 12,
["time"] = 123.901,
["minTime"] = 115.781,
["maxTime"] = 127.467,
["sampleCount"] = 15
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 19,
["time"] = 126.156,
["minTime"] = 123.129,
["maxTime"] = 130.738,
["sampleCount"] = 7
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 13,
["time"] = 128.8135,
["minTime"] = 122.245,
["maxTime"] = 130.808,
["sampleCount"] = 10
},
{
["npcId"] = 71858,
["spellId"] = 144214,
["name"] = "Froststorm Bolt",
["occurrence"] = 14,
["time"] = 128.846,
["minTime"] = 128.715,
["maxTime"] = 128.977,
["sampleCount"] = 2
},
{
["npcId"] = 71859,
["spellId"] = 144090,
["name"] = "Foul Stream",
["occurrence"] = 4,
["time"] = 129.2835,
["minTime"] = 128.378,
["maxTime"] = 130.189,
["sampleCount"] = 2
},
{
["npcId"] = 71859,
["spellId"] = 144215,
["name"] = "Froststorm Strike",
["occurrence"] = 20,
["time"] = 130.3645,
["minTime"] = 129.61,
["maxTime"] = 131.119,
["sampleCount"] = 2
},
{
["npcId"] = 71858,
["spellId"] = 143990,
["name"] = "Foul Geyser",
["occurrence"] = 4,
["time"] = 131.622,
["minTime"] = 131.622,
["maxTime"] = 131.622,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "fe20f5eac0f0e8cdfdc4c03a988be0f8f922b293b427e4d74820aee33af2502f",
["hotfix"] = {

}
} end
