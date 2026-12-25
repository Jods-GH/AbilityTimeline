-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1622] = private.BossTimings[1622] or {}
private.BossTimings[1622]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "all-enemies",
["stageMode"] = "occurrence",
["sampleCount"] = 10,
["partition"] = 5,
["captureDigest"] = "bf02f08d1355d8ff438d0158c2de9372f7118c14c759e77826a49369851f553a",
["stages"] = {
[1] = {
["duration"] = 320.989,
["sourcePhaseID"] = 1,
["sampleCount"] = 10,
["completedSampleCount"] = 10,
["casts"] = {
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 1,
["time"] = 19.9905,
["minTime"] = 16.045,
["maxTime"] = 22.439,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 2,
["time"] = 22.3085,
["minTime"] = 17.688,
["maxTime"] = 31.272,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 1,
["time"] = 27.4405,
["minTime"] = 24.155,
["maxTime"] = 30.659,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 2,
["time"] = 29.9945,
["minTime"] = 25.562,
["maxTime"] = 303.933,
["sampleCount"] = 8
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 3,
["time"] = 32.54,
["minTime"] = 29.04,
["maxTime"] = 295.525,
["sampleCount"] = 10
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 4,
["time"] = 36.874,
["minTime"] = 29.053,
["maxTime"] = 305.442,
["sampleCount"] = 9
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 5,
["time"] = 43.527,
["minTime"] = 38.77,
["maxTime"] = 316.762,
["sampleCount"] = 9
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 1,
["time"] = 72.867,
["minTime"] = 15.432,
["maxTime"] = 125.095,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 1,
["time"] = 74.9535,
["minTime"] = 15.7,
["maxTime"] = 141.524,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 2,
["time"] = 75.2885,
["minTime"] = 17.054,
["maxTime"] = 138.822,
["sampleCount"] = 10
},
{
["npcId"] = 72958,
["spellId"] = 146753,
["name"] = "Healing Tide Totem",
["occurrence"] = 1,
["time"] = 84.309,
["minTime"] = 79.253,
["maxTime"] = 252.759,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 93.9565,
["minTime"] = 66.106,
["maxTime"] = 119.528,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 95.1405,
["minTime"] = 66.26,
["maxTime"] = 121.072,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 3,
["time"] = 104.188,
["minTime"] = 70.603,
["maxTime"] = 240.297,
["sampleCount"] = 10
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 2,
["time"] = 107.635,
["minTime"] = 18.056,
["maxTime"] = 297.442,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 119.344,
["minTime"] = 68.548,
["maxTime"] = 122.743,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 120.4315,
["minTime"] = 66.34,
["maxTime"] = 121.298,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 121.077,
["minTime"] = 69.779,
["maxTime"] = 124.658,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 121.201,
["minTime"] = 69.518,
["maxTime"] = 126.577,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 123.2135,
["minTime"] = 118.661,
["maxTime"] = 145.385,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 123.905,
["minTime"] = 70.038,
["maxTime"] = 126.58,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 124.387,
["minTime"] = 120.344,
["maxTime"] = 133.506,
["sampleCount"] = 10
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 1,
["time"] = 124.436,
["minTime"] = 122.532,
["maxTime"] = 129.436,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 124.6355,
["minTime"] = 120.556,
["maxTime"] = 134.296,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 125.9835,
["minTime"] = 118.677,
["maxTime"] = 148.623,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 127.444,
["minTime"] = 118.678,
["maxTime"] = 271.348,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 127.536,
["minTime"] = 120.581,
["maxTime"] = 138.678,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 127.8895,
["minTime"] = 123.649,
["maxTime"] = 138.845,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 128.284,
["minTime"] = 123.908,
["maxTime"] = 141.656,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 129.27,
["minTime"] = 122.031,
["maxTime"] = 271.349,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 129.996,
["minTime"] = 123.944,
["maxTime"] = 147.22,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 130.887,
["minTime"] = 122.032,
["maxTime"] = 278.099,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 131.4365,
["minTime"] = 126.289,
["maxTime"] = 271.139,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 132.3155,
["minTime"] = 125.263,
["maxTime"] = 279.328,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 132.503,
["minTime"] = 125.264,
["maxTime"] = 281.243,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 132.921,
["minTime"] = 126.372,
["maxTime"] = 271.989,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 133.436,
["minTime"] = 127.348,
["maxTime"] = 165.559,
["sampleCount"] = 10
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 1,
["time"] = 134.2505,
["minTime"] = 133.855,
["maxTime"] = 137.399,
["sampleCount"] = 10
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 2,
["time"] = 134.3125,
["minTime"] = 129.012,
["maxTime"] = 140.798,
["sampleCount"] = 8
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 2,
["time"] = 134.343,
["minTime"] = 133.856,
["maxTime"] = 145.546,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 13,
["time"] = 134.5735,
["minTime"] = 126.412,
["maxTime"] = 279.998,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 134.924,
["minTime"] = 128.509,
["maxTime"] = 282.847,
["sampleCount"] = 10
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 2,
["time"] = 135.204,
["minTime"] = 134.876,
["maxTime"] = 138.305,
["sampleCount"] = 5
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 1,
["time"] = 135.298,
["minTime"] = 134.875,
["maxTime"] = 138.304,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 14,
["time"] = 136.1125,
["minTime"] = 129.61,
["maxTime"] = 280.858,
["sampleCount"] = 10
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 3,
["time"] = 138.466,
["minTime"] = 137.18,
["maxTime"] = 138.747,
["sampleCount"] = 3
},
{
["npcId"] = 72456,
["spellId"] = 147711,
["name"] = "Curse of Venom",
["occurrence"] = 1,
["time"] = 139.154,
["minTime"] = 134.422,
["maxTime"] = 166.277,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 15,
["time"] = 139.3525,
["minTime"] = 129.689,
["maxTime"] = 281.051,
["sampleCount"] = 10
},
{
["npcId"] = 72357,
["spellId"] = 147683,
["name"] = "Thunder Clap",
["occurrence"] = 1,
["time"] = 139.4155,
["minTime"] = 132.751,
["maxTime"] = 180.198,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 16,
["time"] = 140.883,
["minTime"] = 130.204,
["maxTime"] = 283.187,
["sampleCount"] = 10
},
{
["npcId"] = 72357,
["spellId"] = 147688,
["name"] = "Arcing Smash",
["occurrence"] = 1,
["time"] = 141.128,
["minTime"] = 141.128,
["maxTime"] = 141.128,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 141.3495,
["minTime"] = 136.266,
["maxTime"] = 288.6,
["sampleCount"] = 10
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 1,
["time"] = 142.376,
["minTime"] = 137.666,
["maxTime"] = 169.514,
["sampleCount"] = 9
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 4,
["time"] = 144.434,
["minTime"] = 143.661,
["maxTime"] = 145.207,
["sampleCount"] = 2
},
{
["npcId"] = 72357,
["spellId"] = 147688,
["name"] = "Arcing Smash",
["occurrence"] = 2,
["time"] = 145.571,
["minTime"] = 145.571,
["maxTime"] = 145.571,
["sampleCount"] = 1
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 3,
["time"] = 145.6155,
["minTime"] = 145.269,
["maxTime"] = 156.548,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 146.088,
["minTime"] = 140.304,
["maxTime"] = 290.219,
["sampleCount"] = 8
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 3,
["time"] = 146.275,
["minTime"] = 146.198,
["maxTime"] = 146.537,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 17,
["time"] = 146.304,
["minTime"] = 133.465,
["maxTime"] = 285.014,
["sampleCount"] = 10
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 4,
["time"] = 146.72,
["minTime"] = 146.199,
["maxTime"] = 158.386,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 19,
["time"] = 147.065,
["minTime"] = 141.029,
["maxTime"] = 299.978,
["sampleCount"] = 5
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 2,
["time"] = 147.237,
["minTime"] = 140.902,
["maxTime"] = 172.767,
["sampleCount"] = 9
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 4,
["time"] = 147.515,
["minTime"] = 73.861,
["maxTime"] = 298.703,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 18,
["time"] = 148.0295,
["minTime"] = 133.656,
["maxTime"] = 288.684,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 20,
["time"] = 148.3385,
["minTime"] = 144.025,
["maxTime"] = 156.687,
["sampleCount"] = 4
},
{
["npcId"] = 72357,
["spellId"] = 147688,
["name"] = "Arcing Smash",
["occurrence"] = 3,
["time"] = 148.804,
["minTime"] = 148.804,
["maxTime"] = 148.804,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 18,
["time"] = 148.826,
["minTime"] = 139.467,
["maxTime"] = 316.65,
["sampleCount"] = 6
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 3,
["time"] = 149.669,
["minTime"] = 144.136,
["maxTime"] = 176.057,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 19,
["time"] = 150.1525,
["minTime"] = 133.675,
["maxTime"] = 291.007,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 150.825,
["minTime"] = 145.307,
["maxTime"] = 299.19,
["sampleCount"] = 7
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 5,
["time"] = 151.1265,
["minTime"] = 148.921,
["maxTime"] = 153.332,
["sampleCount"] = 2
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 4,
["time"] = 151.366,
["minTime"] = 147.373,
["maxTime"] = 158.501,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 21,
["time"] = 153.5035,
["minTime"] = 147.975,
["maxTime"] = 270.181,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 24,
["time"] = 154.16,
["minTime"] = 140.084,
["maxTime"] = 301.355,
["sampleCount"] = 7
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 5,
["time"] = 154.5595,
["minTime"] = 150.621,
["maxTime"] = 161.748,
["sampleCount"] = 6
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 5,
["time"] = 155.416,
["minTime"] = 155.416,
["maxTime"] = 155.416,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 6,
["time"] = 155.982,
["minTime"] = 153.783,
["maxTime"] = 158.181,
["sampleCount"] = 2
},
{
["npcId"] = 72352,
["spellId"] = 146864,
["name"] = "Shadow Stalk",
["occurrence"] = 4,
["time"] = 156.549,
["minTime"] = 145.713,
["maxTime"] = 156.895,
["sampleCount"] = 3
},
{
["npcId"] = 72352,
["spellId"] = 146868,
["name"] = "Shadow Assault",
["occurrence"] = 5,
["time"] = 158.064,
["minTime"] = 158.064,
["maxTime"] = 158.064,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 6,
["time"] = 159.393,
["minTime"] = 156.512,
["maxTime"] = 164.992,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 22,
["time"] = 159.91,
["minTime"] = 151.213,
["maxTime"] = 275.082,
["sampleCount"] = 3
},
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 7,
["time"] = 161.476,
["minTime"] = 161.476,
["maxTime"] = 161.476,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 23,
["time"] = 161.552,
["minTime"] = 151.214,
["maxTime"] = 279.923,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 3,
["time"] = 161.855,
["minTime"] = 71.414,
["maxTime"] = 297.663,
["sampleCount"] = 9
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 7,
["time"] = 162.642,
["minTime"] = 159.779,
["maxTime"] = 168.253,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 24,
["time"] = 166.425,
["minTime"] = 154.426,
["maxTime"] = 283.184,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 51,
["time"] = 167.382,
["minTime"] = 167.382,
["maxTime"] = 167.382,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 52,
["time"] = 168.158,
["minTime"] = 168.158,
["maxTime"] = 168.158,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 6,
["time"] = 169.8205,
["minTime"] = 38.771,
["maxTime"] = 326.479,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 53,
["time"] = 174.516,
["minTime"] = 174.516,
["maxTime"] = 174.516,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 54,
["time"] = 175.94,
["minTime"] = 175.94,
["maxTime"] = 175.94,
["sampleCount"] = 1
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 1,
["time"] = 182.84,
["minTime"] = 181.539,
["maxTime"] = 186.69,
["sampleCount"] = 8
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 2,
["time"] = 183.9135,
["minTime"] = 182.827,
["maxTime"] = 205.665,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 55,
["time"] = 187.088,
["minTime"] = 187.088,
["maxTime"] = 187.088,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 204.7245,
["minTime"] = 131.222,
["maxTime"] = 289.132,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 13,
["time"] = 207.333,
["minTime"] = 131.75,
["maxTime"] = 290.65,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 20,
["time"] = 211.574,
["minTime"] = 136.668,
["maxTime"] = 294.476,
["sampleCount"] = 10
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 22,
["time"] = 213.307,
["minTime"] = 136.964,
["maxTime"] = 299.669,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 23,
["time"] = 216.4055,
["minTime"] = 139.209,
["maxTime"] = 301.192,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 39,
["time"] = 218.0485,
["minTime"] = 156.165,
["maxTime"] = 279.932,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 25,
["time"] = 218.204,
["minTime"] = 140.162,
["maxTime"] = 309.009,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 17,
["time"] = 218.3495,
["minTime"] = 137.805,
["maxTime"] = 313.585,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 40,
["time"] = 218.932,
["minTime"] = 156.385,
["maxTime"] = 281.479,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 41,
["time"] = 220.935,
["minTime"] = 159.016,
["maxTime"] = 282.854,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 42,
["time"] = 221.1985,
["minTime"] = 159.25,
["maxTime"] = 283.147,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 31,
["time"] = 222.7415,
["minTime"] = 167.397,
["maxTime"] = 278.086,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 43,
["time"] = 224.5865,
["minTime"] = 159.362,
["maxTime"] = 289.811,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 44,
["time"] = 228.316,
["minTime"] = 161.905,
["maxTime"] = 294.727,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 45,
["time"] = 229.841,
["minTime"] = 161.96,
["maxTime"] = 297.722,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 1,
["time"] = 230.285,
["minTime"] = 67.601,
["maxTime"] = 252.314,
["sampleCount"] = 7
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 1,
["time"] = 230.285,
["minTime"] = 67.602,
["maxTime"] = 252.315,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 46,
["time"] = 230.6175,
["minTime"] = 162.185,
["maxTime"] = 299.05,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 2,
["time"] = 231.6835,
["minTime"] = 229.827,
["maxTime"] = 233.54,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 2,
["time"] = 231.684,
["minTime"] = 229.827,
["maxTime"] = 233.541,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 231.7185,
["minTime"] = 156.878,
["maxTime"] = 300.813,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 47,
["time"] = 234.6705,
["minTime"] = 165.177,
["maxTime"] = 304.164,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 1,
["time"] = 234.7945,
["minTime"] = 233.008,
["maxTime"] = 236.577,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 48,
["time"] = 236.2695,
["minTime"] = 165.223,
["maxTime"] = 307.316,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 49,
["time"] = 237.8215,
["minTime"] = 165.24,
["maxTime"] = 310.403,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 50,
["time"] = 238.0825,
["minTime"] = 165.599,
["maxTime"] = 310.566,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 5,
["time"] = 241.439,
["minTime"] = 74.332,
["maxTime"] = 301.044,
["sampleCount"] = 9
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 4,
["time"] = 242.201,
["minTime"] = 71.608,
["maxTime"] = 311.843,
["sampleCount"] = 9
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 2,
["time"] = 242.707,
["minTime"] = 241.098,
["maxTime"] = 244.682,
["sampleCount"] = 8
},
{
["npcId"] = 72355,
["spellId"] = 146769,
["name"] = "Crusher's Call",
["occurrence"] = 1,
["time"] = 244.4195,
["minTime"] = 243.956,
["maxTime"] = 245.996,
["sampleCount"] = 8
},
{
["npcId"] = 72958,
["spellId"] = 146753,
["name"] = "Healing Tide Totem",
["occurrence"] = 2,
["time"] = 246.127,
["minTime"] = 245.554,
["maxTime"] = 250.651,
["sampleCount"] = 7
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 3,
["time"] = 247.459,
["minTime"] = 247.459,
["maxTime"] = 247.459,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 3,
["time"] = 247.46,
["minTime"] = 247.46,
["maxTime"] = 247.46,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146848,
["name"] = "Skull Cracker",
["occurrence"] = 1,
["time"] = 248.73,
["minTime"] = 247.088,
["maxTime"] = 250.495,
["sampleCount"] = 8
},
{
["npcId"] = 72958,
["spellId"] = 147820,
["name"] = "Tidal Wave",
["occurrence"] = 4,
["time"] = 249.753,
["minTime"] = 249.753,
["maxTime"] = 249.753,
["sampleCount"] = 1
},
{
["npcId"] = 72958,
["spellId"] = 148522,
["name"] = "Tidal Wave",
["occurrence"] = 4,
["time"] = 249.753,
["minTime"] = 249.753,
["maxTime"] = 249.753,
["sampleCount"] = 1
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 3,
["time"] = 254.1365,
["minTime"] = 253.671,
["maxTime"] = 255.978,
["sampleCount"] = 8
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 4,
["time"] = 263.688,
["minTime"] = 263.547,
["maxTime"] = 263.797,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 56,
["time"] = 270.1,
["minTime"] = 270.1,
["maxTime"] = 270.1,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 57,
["time"] = 270.313,
["minTime"] = 270.313,
["maxTime"] = 270.313,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 58,
["time"] = 270.976,
["minTime"] = 270.976,
["maxTime"] = 270.976,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 25,
["time"] = 271.303,
["minTime"] = 157.667,
["maxTime"] = 286.43,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 26,
["time"] = 271.304,
["minTime"] = 160.894,
["maxTime"] = 289.651,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 27,
["time"] = 272.1,
["minTime"] = 160.895,
["maxTime"] = 296.168,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 27,
["time"] = 272.1,
["minTime"] = 143.256,
["maxTime"] = 292.354,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 59,
["time"] = 273.617,
["minTime"] = 273.617,
["maxTime"] = 273.617,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 34,
["time"] = 273.836,
["minTime"] = 149.801,
["maxTime"] = 291.695,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 32,
["time"] = 274.3765,
["minTime"] = 269.031,
["maxTime"] = 279.722,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 60,
["time"] = 274.39,
["minTime"] = 274.39,
["maxTime"] = 274.39,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 61,
["time"] = 274.599,
["minTime"] = 274.599,
["maxTime"] = 274.599,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 28,
["time"] = 274.864,
["minTime"] = 160.896,
["maxTime"] = 299.365,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 21,
["time"] = 275.633,
["minTime"] = 136.86,
["maxTime"] = 298.216,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 29,
["time"] = 276.467,
["minTime"] = 164.149,
["maxTime"] = 302.638,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 35,
["time"] = 276.684,
["minTime"] = 152.547,
["maxTime"] = 297.76,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 26,
["time"] = 276.758,
["minTime"] = 142.63,
["maxTime"] = 309.207,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 36,
["time"] = 276.8,
["minTime"] = 152.784,
["maxTime"] = 298.059,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 28,
["time"] = 276.908,
["minTime"] = 143.317,
["maxTime"] = 302.433,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 33,
["time"] = 276.979,
["minTime"] = 272.619,
["maxTime"] = 281.339,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 34,
["time"] = 276.98,
["minTime"] = 272.62,
["maxTime"] = 281.34,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 14,
["time"] = 277.3,
["minTime"] = 134.467,
["maxTime"] = 300.42,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 15,
["time"] = 277.301,
["minTime"] = 136.186,
["maxTime"] = 305.297,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 29,
["time"] = 277.336,
["minTime"] = 146.374,
["maxTime"] = 307.27,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 62,
["time"] = 277.656,
["minTime"] = 277.656,
["maxTime"] = 277.656,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 63,
["time"] = 277.761,
["minTime"] = 277.761,
["maxTime"] = 277.761,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 64,
["time"] = 277.774,
["minTime"] = 277.774,
["maxTime"] = 277.774,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 30,
["time"] = 278.085,
["minTime"] = 164.166,
["maxTime"] = 305.899,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 30,
["time"] = 278.222,
["minTime"] = 146.547,
["maxTime"] = 312.116,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 37,
["time"] = 278.391,
["minTime"] = 153.143,
["maxTime"] = 301.209,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 32,
["time"] = 279.073,
["minTime"] = 149.149,
["maxTime"] = 301.773,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 279.4065,
["minTime"] = 166.641,
["maxTime"] = 308.961,
["sampleCount"] = 6
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 38,
["time"] = 279.82,
["minTime"] = 156.067,
["maxTime"] = 304.541,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 65,
["time"] = 280.366,
["minTime"] = 280.366,
["maxTime"] = 280.366,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 66,
["time"] = 280.409,
["minTime"] = 280.409,
["maxTime"] = 280.409,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 16,
["time"] = 280.567,
["minTime"] = 136.187,
["maxTime"] = 310.166,
["sampleCount"] = 9
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 33,
["time"] = 280.798,
["minTime"] = 149.633,
["maxTime"] = 303.189,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 67,
["time"] = 280.883,
["minTime"] = 280.883,
["maxTime"] = 280.883,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 68,
["time"] = 280.884,
["minTime"] = 280.884,
["maxTime"] = 280.884,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 69,
["time"] = 281.086,
["minTime"] = 281.086,
["maxTime"] = 281.086,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 1,
["time"] = 281.656,
["minTime"] = 277.207,
["maxTime"] = 288.066,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 31,
["time"] = 281.816,
["minTime"] = 146.688,
["maxTime"] = 315.4,
["sampleCount"] = 5
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 2,
["time"] = 283.0825,
["minTime"] = 279.102,
["maxTime"] = 289.565,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 70,
["time"] = 283.988,
["minTime"] = 283.988,
["maxTime"] = 283.988,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 71,
["time"] = 284.349,
["minTime"] = 284.349,
["maxTime"] = 284.349,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 3,
["time"] = 285.1105,
["minTime"] = 280.764,
["maxTime"] = 291.167,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 35,
["time"] = 285.8675,
["minTime"] = 275.859,
["maxTime"] = 295.876,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 4,
["time"] = 286.718,
["minTime"] = 282.42,
["maxTime"] = 292.784,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 72,
["time"] = 287.459,
["minTime"] = 287.459,
["maxTime"] = 287.459,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 5,
["time"] = 288.328,
["minTime"] = 284.008,
["maxTime"] = 294.396,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 40,
["time"] = 288.833,
["minTime"] = 288.833,
["maxTime"] = 288.833,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 6,
["time"] = 289.951,
["minTime"] = 285.233,
["maxTime"] = 296.003,
["sampleCount"] = 8
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 7,
["time"] = 290.273,
["minTime"] = 145.987,
["maxTime"] = 316.268,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 36,
["time"] = 290.725,
["minTime"] = 279.098,
["maxTime"] = 302.352,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 73,
["time"] = 290.838,
["minTime"] = 290.838,
["maxTime"] = 290.838,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 41,
["time"] = 292.069,
["minTime"] = 292.069,
["maxTime"] = 292.069,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 7,
["time"] = 292.07,
["minTime"] = 286.906,
["maxTime"] = 297.641,
["sampleCount"] = 7
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 5,
["time"] = 292.791,
["minTime"] = 71.68,
["maxTime"] = 298.592,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 74,
["time"] = 293.901,
["minTime"] = 293.901,
["maxTime"] = 293.901,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 37,
["time"] = 293.972,
["minTime"] = 282.345,
["maxTime"] = 305.599,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 8,
["time"] = 294.03,
["minTime"] = 288.491,
["maxTime"] = 299.25,
["sampleCount"] = 6
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 8,
["time"] = 294.0675,
["minTime"] = 236.697,
["maxTime"] = 307.248,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 294.458,
["minTime"] = 292.308,
["maxTime"] = 298.232,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 42,
["time"] = 295.297,
["minTime"] = 295.297,
["maxTime"] = 295.297,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 9,
["time"] = 295.317,
["minTime"] = 290.201,
["maxTime"] = 296.374,
["sampleCount"] = 3
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 38,
["time"] = 295.485,
["minTime"] = 282.346,
["maxTime"] = 308.624,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 6,
["time"] = 295.753,
["minTime"] = 78.837,
["maxTime"] = 315.898,
["sampleCount"] = 7
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 39,
["time"] = 297.204,
["minTime"] = 285.583,
["maxTime"] = 308.825,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 75,
["time"] = 297.239,
["minTime"] = 297.239,
["maxTime"] = 297.239,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 10,
["time"] = 297.4565,
["minTime"] = 296.936,
["maxTime"] = 297.977,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 297.52,
["minTime"] = 287.473,
["maxTime"] = 308.962,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 76,
["time"] = 297.628,
["minTime"] = 297.628,
["maxTime"] = 297.628,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 11,
["time"] = 298.3065,
["minTime"] = 294.882,
["maxTime"] = 301.731,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 6,
["time"] = 298.4595,
["minTime"] = 136.724,
["maxTime"] = 312.896,
["sampleCount"] = 8
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 77,
["time"] = 298.555,
["minTime"] = 298.555,
["maxTime"] = 298.555,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 298.908,
["minTime"] = 297.576,
["maxTime"] = 307.562,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 10,
["time"] = 299.196,
["minTime"] = 289.77,
["maxTime"] = 312.529,
["sampleCount"] = 3
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 12,
["time"] = 299.258,
["minTime"] = 299.258,
["maxTime"] = 299.258,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 7,
["time"] = 299.508,
["minTime"] = 167.916,
["maxTime"] = 304.405,
["sampleCount"] = 6
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 11,
["time"] = 299.601,
["minTime"] = 299.601,
["maxTime"] = 299.601,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 43,
["time"] = 299.619,
["minTime"] = 299.619,
["maxTime"] = 299.619,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 9,
["time"] = 300.129,
["minTime"] = 277.93,
["maxTime"] = 318.565,
["sampleCount"] = 4
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 4,
["time"] = 300.545,
["minTime"] = 300.545,
["maxTime"] = 300.545,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 9,
["time"] = 300.706,
["minTime"] = 236.027,
["maxTime"] = 314.751,
["sampleCount"] = 4
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 3,
["time"] = 300.861,
["minTime"] = 54.995,
["maxTime"] = 331.323,
["sampleCount"] = 5
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 12,
["time"] = 301.224,
["minTime"] = 301.224,
["maxTime"] = 301.224,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 78,
["time"] = 301.568,
["minTime"] = 301.568,
["maxTime"] = 301.568,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 7,
["time"] = 302.449,
["minTime"] = 52.227,
["maxTime"] = 310.417,
["sampleCount"] = 5
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 2,
["time"] = 303.355,
["minTime"] = 303.355,
["maxTime"] = 303.355,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 3,
["time"] = 303.689,
["minTime"] = 303.689,
["maxTime"] = 303.689,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 4,
["time"] = 303.943,
["minTime"] = 303.943,
["maxTime"] = 303.943,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 5,
["time"] = 304.055,
["minTime"] = 304.055,
["maxTime"] = 304.055,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 12,
["time"] = 304.275,
["minTime"] = 304.275,
["maxTime"] = 304.275,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 8,
["time"] = 304.41,
["minTime"] = 186.759,
["maxTime"] = 310.167,
["sampleCount"] = 5
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 1,
["time"] = 305.5625,
["minTime"] = 303.056,
["maxTime"] = 308.069,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 44,
["time"] = 306.641,
["minTime"] = 306.641,
["maxTime"] = 306.641,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 13,
["time"] = 306.78,
["minTime"] = 306.78,
["maxTime"] = 306.78,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 6,
["time"] = 307.568,
["minTime"] = 307.568,
["maxTime"] = 307.568,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 79,
["time"] = 307.718,
["minTime"] = 307.718,
["maxTime"] = 307.718,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 7,
["time"] = 307.86,
["minTime"] = 307.86,
["maxTime"] = 307.86,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 10,
["time"] = 308.098,
["minTime"] = 288.058,
["maxTime"] = 308.759,
["sampleCount"] = 3
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 8,
["time"] = 308.17,
["minTime"] = 308.17,
["maxTime"] = 308.17,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 9,
["time"] = 308.457,
["minTime"] = 308.457,
["maxTime"] = 308.457,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 11,
["time"] = 308.502,
["minTime"] = 300.704,
["maxTime"] = 317.018,
["sampleCount"] = 3
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 10,
["time"] = 308.567,
["minTime"] = 308.567,
["maxTime"] = 308.567,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 80,
["time"] = 308.832,
["minTime"] = 308.832,
["maxTime"] = 308.832,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 8,
["time"] = 309.027,
["minTime"] = 293.17,
["maxTime"] = 318.599,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 45,
["time"] = 309.824,
["minTime"] = 309.824,
["maxTime"] = 309.824,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 46,
["time"] = 309.851,
["minTime"] = 309.851,
["maxTime"] = 309.851,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 13,
["time"] = 309.967,
["minTime"] = 309.967,
["maxTime"] = 309.967,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 9,
["time"] = 310.6665,
["minTime"] = 305.716,
["maxTime"] = 315.617,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 81,
["time"] = 311.482,
["minTime"] = 311.482,
["maxTime"] = 311.482,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 82,
["time"] = 311.745,
["minTime"] = 311.745,
["maxTime"] = 311.745,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 14,
["time"] = 311.788,
["minTime"] = 311.788,
["maxTime"] = 311.788,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 15,
["time"] = 317.355,
["minTime"] = 317.355,
["maxTime"] = 317.355,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 10,
["time"] = 320.4105,
["minTime"] = 315.468,
["maxTime"] = 325.353,
["sampleCount"] = 2
}
}
},
[2] = {
["duration"] = 239.629,
["sourcePhaseID"] = 2,
["sampleCount"] = 10,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 72456,
["spellId"] = 146902,
["name"] = "Poison-Tipped Blades",
["occurrence"] = 1,
["time"] = 0.734,
["minTime"] = 0.734,
["maxTime"] = 0.734,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 1,
["time"] = 5.347,
["minTime"] = 1.279,
["maxTime"] = 89.703,
["sampleCount"] = 3
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 1,
["time"] = 6.001,
["minTime"] = 1.559,
["maxTime"] = 146.898,
["sampleCount"] = 10
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 1,
["time"] = 7.606,
["minTime"] = 1.533,
["maxTime"] = 13.679,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 8.35,
["minTime"] = 8.35,
["maxTime"] = 8.35,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147711,
["name"] = "Curse of Venom",
["occurrence"] = 1,
["time"] = 10.442,
["minTime"] = 10.442,
["maxTime"] = 10.442,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 2,
["time"] = 10.8525,
["minTime"] = 4.775,
["maxTime"] = 16.93,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 11.595,
["minTime"] = 11.595,
["maxTime"] = 11.595,
["sampleCount"] = 1
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 3,
["time"] = 14.0905,
["minTime"] = 8,
["maxTime"] = 20.181,
["sampleCount"] = 2
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 5,
["time"] = 14.478,
["minTime"] = 14.478,
["maxTime"] = 14.478,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 1,
["time"] = 16.283,
["minTime"] = 3.92,
["maxTime"] = 155.004,
["sampleCount"] = 7
},
{
["npcId"] = 72456,
["spellId"] = 147713,
["name"] = "Venom Bolt Volley",
["occurrence"] = 4,
["time"] = 17.3235,
["minTime"] = 11.245,
["maxTime"] = 23.402,
["sampleCount"] = 2
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 2,
["time"] = 23.505,
["minTime"] = 14.883,
["maxTime"] = 166.836,
["sampleCount"] = 7
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 2,
["time"] = 31.074,
["minTime"] = 31.074,
["maxTime"] = 31.074,
["sampleCount"] = 1
},
{
["npcId"] = 72943,
["spellId"] = 146776,
["name"] = "Flame Breath",
["occurrence"] = 1,
["time"] = 33.3145,
["minTime"] = 29.865,
["maxTime"] = 36.764,
["sampleCount"] = 2
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 3,
["time"] = 34.025,
["minTime"] = 27.776,
["maxTime"] = 176.073,
["sampleCount"] = 7
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 2,
["time"] = 50.0275,
["minTime"] = 38.804,
["maxTime"] = 186.162,
["sampleCount"] = 6
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 4,
["time"] = 51.847,
["minTime"] = 37.532,
["maxTime"] = 194.252,
["sampleCount"] = 5
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 68.7295,
["minTime"] = 1.302,
["maxTime"] = 136.157,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 69.1205,
["minTime"] = 0.201,
["maxTime"] = 138.04,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 70.564,
["minTime"] = 2.22,
["maxTime"] = 138.908,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 71.0345,
["minTime"] = 3.145,
["maxTime"] = 138.924,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 1,
["time"] = 73.888,
["minTime"] = 2.406,
["maxTime"] = 145.37,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 75.153,
["minTime"] = 8.644,
["maxTime"] = 141.662,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 77.2325,
["minTime"] = 11.852,
["maxTime"] = 142.613,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 1,
["time"] = 78.2355,
["minTime"] = 1.9,
["maxTime"] = 154.571,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 2,
["time"] = 83.992,
["minTime"] = 9.389,
["maxTime"] = 143.863,
["sampleCount"] = 3
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 1,
["time"] = 84.583,
["minTime"] = 81.287,
["maxTime"] = 87.879,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 2,
["time"] = 92.6335,
["minTime"] = 88.993,
["maxTime"] = 96.274,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146769,
["name"] = "Crusher's Call",
["occurrence"] = 1,
["time"] = 95.0505,
["minTime"] = 92.224,
["maxTime"] = 97.877,
["sampleCount"] = 2
},
{
["npcId"] = 72958,
["spellId"] = 146753,
["name"] = "Healing Tide Totem",
["occurrence"] = 1,
["time"] = 96.6645,
["minTime"] = 95.453,
["maxTime"] = 97.876,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146848,
["name"] = "Skull Cracker",
["occurrence"] = 1,
["time"] = 99.557,
["minTime"] = 96.734,
["maxTime"] = 102.38,
["sampleCount"] = 2
},
{
["npcId"] = 72355,
["spellId"] = 146849,
["name"] = "Shattering Cleave",
["occurrence"] = 3,
["time"] = 107.602,
["minTime"] = 107.602,
["maxTime"] = 107.602,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 2,
["time"] = 118.1975,
["minTime"] = 85.51,
["maxTime"] = 150.885,
["sampleCount"] = 2
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 5,
["time"] = 122.9735,
["minTime"] = 56.643,
["maxTime"] = 203.978,
["sampleCount"] = 4
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 2,
["time"] = 131.6205,
["minTime"] = 126.012,
["maxTime"] = 137.229,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 3,
["time"] = 132.9585,
["minTime"] = 126.109,
["maxTime"] = 139.808,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 134.8705,
["minTime"] = 127.106,
["maxTime"] = 142.635,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 136.0795,
["minTime"] = 127.912,
["maxTime"] = 144.247,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 1,
["time"] = 138.842,
["minTime"] = 131.8,
["maxTime"] = 145.884,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 147552,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 140.372,
["minTime"] = 140.372,
["maxTime"] = 140.372,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 4,
["time"] = 140.929,
["minTime"] = 140.929,
["maxTime"] = 140.929,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 2,
["time"] = 142.0315,
["minTime"] = 136.565,
["maxTime"] = 147.498,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 5,
["time"] = 143.028,
["minTime"] = 143.028,
["maxTime"] = 143.028,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 6,
["time"] = 143.056,
["minTime"] = 143.056,
["maxTime"] = 143.056,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 143.417,
["minTime"] = 140.52,
["maxTime"] = 146.314,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 3,
["time"] = 143.4535,
["minTime"] = 138.185,
["maxTime"] = 148.722,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 6,
["time"] = 144.648,
["minTime"] = 144.648,
["maxTime"] = 144.648,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 7,
["time"] = 144.649,
["minTime"] = 144.649,
["maxTime"] = 144.649,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 7,
["time"] = 144.665,
["minTime"] = 144.665,
["maxTime"] = 144.665,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 3,
["time"] = 145.203,
["minTime"] = 139.121,
["maxTime"] = 151.285,
["sampleCount"] = 2
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 4,
["time"] = 145.276,
["minTime"] = 139.812,
["maxTime"] = 150.74,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 8,
["time"] = 146.264,
["minTime"] = 146.264,
["maxTime"] = 146.264,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 8,
["time"] = 146.275,
["minTime"] = 146.275,
["maxTime"] = 146.275,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 146.399,
["minTime"] = 146.399,
["maxTime"] = 146.399,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 146773,
["name"] = "Shoot",
["occurrence"] = 5,
["time"] = 146.903,
["minTime"] = 141.435,
["maxTime"] = 152.371,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 147.466,
["minTime"] = 147.466,
["maxTime"] = 147.466,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 9,
["time"] = 147.894,
["minTime"] = 147.894,
["maxTime"] = 147.894,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 3,
["time"] = 149.4125,
["minTime"] = 145.571,
["maxTime"] = 153.254,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 10,
["time"] = 149.483,
["minTime"] = 149.483,
["maxTime"] = 149.483,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 149.585,
["minTime"] = 149.585,
["maxTime"] = 149.585,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 151.442,
["minTime"] = 151.442,
["maxTime"] = 151.442,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 1,
["time"] = 151.498,
["minTime"] = 151.498,
["maxTime"] = 151.498,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 2,
["time"] = 151.799,
["minTime"] = 151.799,
["maxTime"] = 151.799,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 3,
["time"] = 152.105,
["minTime"] = 152.105,
["maxTime"] = 152.105,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 4,
["time"] = 152.416,
["minTime"] = 152.416,
["maxTime"] = 152.416,
["sampleCount"] = 1
},
{
["npcId"] = 72356,
["spellId"] = 147824,
["name"] = "Muzzle Spray",
["occurrence"] = 5,
["time"] = 152.505,
["minTime"] = 152.505,
["maxTime"] = 152.505,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 11,
["time"] = 152.742,
["minTime"] = 152.742,
["maxTime"] = 152.742,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 13,
["time"] = 154.621,
["minTime"] = 154.621,
["maxTime"] = 154.621,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 14,
["time"] = 154.756,
["minTime"] = 154.756,
["maxTime"] = 154.756,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 4,
["time"] = 155.6945,
["minTime"] = 147.404,
["maxTime"] = 163.985,
["sampleCount"] = 2
},
{
["npcId"] = 72353,
["spellId"] = 146763,
["name"] = "Flame Arrows",
["occurrence"] = 12,
["time"] = 155.982,
["minTime"] = 155.982,
["maxTime"] = 155.982,
["sampleCount"] = 1
},
{
["npcId"] = 72353,
["spellId"] = 146764,
["name"] = "Flame Arrows",
["occurrence"] = 15,
["time"] = 157.873,
["minTime"] = 157.873,
["maxTime"] = 157.873,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 6,
["time"] = 160.433,
["minTime"] = 160.433,
["maxTime"] = 160.433,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 4,
["time"] = 160.96,
["minTime"] = 160.96,
["maxTime"] = 160.96,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 5,
["time"] = 164.819,
["minTime"] = 156.434,
["maxTime"] = 173.204,
["sampleCount"] = 2
},
{
["npcId"] = 72941,
["spellId"] = 146747,
["name"] = "Dragonmaw Strike",
["occurrence"] = 7,
["time"] = 166.962,
["minTime"] = 166.962,
["maxTime"] = 166.962,
["sampleCount"] = 1
},
{
["npcId"] = 72941,
["spellId"] = 147669,
["name"] = "Throw Axe",
["occurrence"] = 5,
["time"] = 170.184,
["minTime"] = 170.184,
["maxTime"] = 170.184,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 6,
["time"] = 194.198,
["minTime"] = 194.198,
["maxTime"] = 194.198,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 7,
["time"] = 203.923,
["minTime"] = 203.923,
["maxTime"] = 203.923,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 146899,
["name"] = "Fracture",
["occurrence"] = 3,
["time"] = 212.424,
["minTime"] = 212.424,
["maxTime"] = 212.424,
["sampleCount"] = 1
},
{
["npcId"] = 72945,
["spellId"] = 147204,
["name"] = "Shattering Roar",
["occurrence"] = 8,
["time"] = 216.501,
["minTime"] = 216.501,
["maxTime"] = 216.501,
["sampleCount"] = 1
}
}
}
},
["collectionFingerprint"] = "a91a9664c61615916d6a8ea8cda465994c5d9b1836353d57baaa526d79bf5d6f",
["hotfix"] = {

}
} end
