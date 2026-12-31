-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[1594] = private.BossTimings[1594] or {}
private.BossTimings[1594]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "all-enemies",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 5,
["captureDigest"] = "a1e87c1015f871f1ae17edc296da911a3783ef7047bb86ca66645e4b842b7d6d",
["stages"] = {
[1] = {
["duration"] = 264.32,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 72828,
["spellId"] = 146253,
["name"] = "Path of Blossoms",
["occurrence"] = 1,
["time"] = 16.673,
["minTime"] = 11.411,
["maxTime"] = 170.07,
["sampleCount"] = 23
},
{
["npcId"] = 72810,
["spellId"] = 146180,
["name"] = "Gusting Crane Kick",
["occurrence"] = 1,
["time"] = 18.51,
["minTime"] = 9.494,
["maxTime"] = 146.431,
["sampleCount"] = 21
},
{
["npcId"] = 72810,
["spellId"] = 145746,
["name"] = "Jab",
["occurrence"] = 1,
["time"] = 19.324,
["minTime"] = 7.779,
["maxTime"] = 193.111,
["sampleCount"] = 21
},
{
["npcId"] = 72810,
["spellId"] = 148196,
["name"] = "Jab",
["occurrence"] = 1,
["time"] = 21.7755,
["minTime"] = 6.887,
["maxTime"] = 148.571,
["sampleCount"] = 20
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 1,
["time"] = 27.7625,
["minTime"] = 1.078,
["maxTime"] = 39.152,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 2,
["time"] = 29.081,
["minTime"] = 1.079,
["maxTime"] = 40.777,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 3,
["time"] = 29.3835,
["minTime"] = 2.691,
["maxTime"] = 40.778,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 1,
["time"] = 29.639,
["minTime"] = 9.404,
["maxTime"] = 75.155,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 4,
["time"] = 30.9985,
["minTime"] = 2.692,
["maxTime"] = 77.435,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 5,
["time"] = 31.808,
["minTime"] = 4.32,
["maxTime"] = 83.587,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 2,
["time"] = 35.1535,
["minTime"] = 14.926,
["maxTime"] = 80.681,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 1,
["time"] = 35.4285,
["minTime"] = 19.169,
["maxTime"] = 91.901,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 1,
["time"] = 37.8985,
["minTime"] = 30.083,
["maxTime"] = 114.632,
["sampleCount"] = 24
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 1,
["time"] = 38.0805,
["minTime"] = 13.916,
["maxTime"] = 136.572,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 1,
["time"] = 39.1865,
["minTime"] = 22.232,
["maxTime"] = 95.6,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 6,
["time"] = 39.5775,
["minTime"] = 4.321,
["maxTime"] = 86.114,
["sampleCount"] = 24
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 1,
["time"] = 40.46,
["minTime"] = 15.27,
["maxTime"] = 227.56,
["sampleCount"] = 24
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 1,
["time"] = 42.341,
["minTime"] = 19.173,
["maxTime"] = 137.506,
["sampleCount"] = 24
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 1,
["time"] = 44.597,
["minTime"] = 20.742,
["maxTime"] = 123.922,
["sampleCount"] = 24
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 2,
["time"] = 45.0335,
["minTime"] = 20.466,
["maxTime"] = 138.771,
["sampleCount"] = 24
},
{
["npcId"] = 71378,
["spellId"] = 144853,
["name"] = "Carnivorous Bite",
["occurrence"] = 4,
["time"] = 45.89,
["minTime"] = 45.89,
["maxTime"] = 45.89,
["sampleCount"] = 1
},
{
["npcId"] = 73724,
["spellId"] = 145998,
["name"] = "Strength of the Stone",
["occurrence"] = 1,
["time"] = 45.939,
["minTime"] = 16.528,
["maxTime"] = 190.092,
["sampleCount"] = 23
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 2,
["time"] = 45.994,
["minTime"] = 21.567,
["maxTime"] = 100.356,
["sampleCount"] = 24
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 2,
["time"] = 46.071,
["minTime"] = 19.603,
["maxTime"] = 198.031,
["sampleCount"] = 24
},
{
["npcId"] = 73951,
["spellId"] = 148762,
["name"] = "Pheromone Cloud",
["occurrence"] = 1,
["time"] = 47.389,
["minTime"] = 23.962,
["maxTime"] = 204.158,
["sampleCount"] = 22
},
{
["npcId"] = 71393,
["spellId"] = 142934,
["name"] = "Torment",
["occurrence"] = 1,
["time"] = 47.8025,
["minTime"] = 27.561,
["maxTime"] = 93.976,
["sampleCount"] = 24
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 3,
["time"] = 47.8825,
["minTime"] = 21.68,
["maxTime"] = 140.018,
["sampleCount"] = 24
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 1,
["time"] = 48.4155,
["minTime"] = 29.922,
["maxTime"] = 96.279,
["sampleCount"] = 24
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 1,
["time"] = 48.598,
["minTime"] = 6.467,
["maxTime"] = 166.246,
["sampleCount"] = 25
},
{
["npcId"] = 73951,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 1,
["time"] = 48.633,
["minTime"] = 25.204,
["maxTime"] = 205.395,
["sampleCount"] = 22
},
{
["npcId"] = 71395,
["spellId"] = 145288,
["name"] = "Matter Scramble",
["occurrence"] = 1,
["time"] = 49.311,
["minTime"] = 32.75,
["maxTime"] = 141.336,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 2,
["time"] = 49.7155,
["minTime"] = 25.057,
["maxTime"] = 104.331,
["sampleCount"] = 24
},
{
["npcId"] = 73724,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 1,
["time"] = 53.683,
["minTime"] = 24.05,
["maxTime"] = 197.591,
["sampleCount"] = 23
},
{
["npcId"] = 71385,
["spellId"] = 145712,
["name"] = "Gusting Bomb",
["occurrence"] = 1,
["time"] = 57.138,
["minTime"] = 18.72,
["maxTime"] = 183.623,
["sampleCount"] = 23
},
{
["npcId"] = 71405,
["spellId"] = 145812,
["name"] = "Rage of the Empress",
["occurrence"] = 1,
["time"] = 57.593,
["minTime"] = 38.298,
["maxTime"] = 179.251,
["sampleCount"] = 23
},
{
["npcId"] = 73951,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 2,
["time"] = 58.558,
["minTime"] = 34.536,
["maxTime"] = 215.087,
["sampleCount"] = 22
},
{
["npcId"] = 73724,
["spellId"] = 148518,
["name"] = "Molten Fist",
["occurrence"] = 1,
["time"] = 59.411,
["minTime"] = 30.276,
["maxTime"] = 203.374,
["sampleCount"] = 23
},
{
["npcId"] = 71397,
["spellId"] = 145786,
["name"] = "Residue",
["occurrence"] = 1,
["time"] = 59.831,
["minTime"] = 29.843,
["maxTime"] = 132.594,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 2,
["time"] = 61.4215,
["minTime"] = 33.746,
["maxTime"] = 180.5,
["sampleCount"] = 24
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 3,
["time"] = 61.513,
["minTime"] = 34.951,
["maxTime"] = 199.649,
["sampleCount"] = 24
},
{
["npcId"] = 73724,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 2,
["time"] = 65.015,
["minTime"] = 36.59,
["maxTime"] = 208.92,
["sampleCount"] = 23
},
{
["npcId"] = 71395,
["spellId"] = 142947,
["name"] = "Crimson Reconstitution",
["occurrence"] = 1,
["time"] = 65.402,
["minTime"] = 41.986,
["maxTime"] = 150.702,
["sampleCount"] = 23
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 4,
["time"] = 66.991,
["minTime"] = 37.678,
["maxTime"] = 223.037,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 3,
["time"] = 68.2895,
["minTime"] = 20.412,
["maxTime"] = 178.065,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 3,
["time"] = 69.5845,
["minTime"] = 44.668,
["maxTime"] = 182.12,
["sampleCount"] = 24
},
{
["npcId"] = 73951,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 5,
["time"] = 70.0385,
["minTime"] = 66.731,
["maxTime"] = 73.346,
["sampleCount"] = 2
},
{
["npcId"] = 73948,
["spellId"] = 148762,
["name"] = "Pheromone Cloud",
["occurrence"] = 1,
["time"] = 70.945,
["minTime"] = 23.974,
["maxTime"] = 203.925,
["sampleCount"] = 20
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 7,
["time"] = 71.445,
["minTime"] = 10.518,
["maxTime"] = 87.735,
["sampleCount"] = 24
},
{
["npcId"] = 73948,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 1,
["time"] = 72.191,
["minTime"] = 25.22,
["maxTime"] = 205.163,
["sampleCount"] = 20
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 2,
["time"] = 72.675,
["minTime"] = 37.314,
["maxTime"] = 162.277,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 8,
["time"] = 75.204,
["minTime"] = 12.111,
["maxTime"] = 130.58,
["sampleCount"] = 24
},
{
["npcId"] = 73951,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 3,
["time"] = 75.522,
["minTime"] = 44.662,
["maxTime"] = 222.506,
["sampleCount"] = 17
},
{
["npcId"] = 71378,
["spellId"] = 144853,
["name"] = "Carnivorous Bite",
["occurrence"] = 1,
["time"] = 75.879,
["minTime"] = 43.466,
["maxTime"] = 166.784,
["sampleCount"] = 7
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 2,
["time"] = 76.956,
["minTime"] = 45.3,
["maxTime"] = 211.597,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 9,
["time"] = 77.154,
["minTime"] = 12.112,
["maxTime"] = 130.581,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 4,
["time"] = 77.303,
["minTime"] = 25.894,
["maxTime"] = 182.695,
["sampleCount"] = 24
},
{
["npcId"] = 71385,
["spellId"] = 145712,
["name"] = "Gusting Bomb",
["occurrence"] = 2,
["time"] = 78.238,
["minTime"] = 41.419,
["maxTime"] = 233.859,
["sampleCount"] = 23
},
{
["npcId"] = 73724,
["spellId"] = 148518,
["name"] = "Molten Fist",
["occurrence"] = 2,
["time"] = 78.339,
["minTime"] = 45.785,
["maxTime"] = 214.677,
["sampleCount"] = 16
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 10,
["time"] = 79.571,
["minTime"] = 12.114,
["maxTime"] = 133.077,
["sampleCount"] = 24
},
{
["npcId"] = 73948,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 2,
["time"] = 81.94,
["minTime"] = 34.935,
["maxTime"] = 214.906,
["sampleCount"] = 20
},
{
["npcId"] = 71393,
["spellId"] = 142934,
["name"] = "Torment",
["occurrence"] = 2,
["time"] = 82.513,
["minTime"] = 59.739,
["maxTime"] = 172.281,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 4,
["time"] = 82.717,
["minTime"] = 48.336,
["maxTime"] = 216.978,
["sampleCount"] = 23
},
{
["npcId"] = 73724,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 3,
["time"] = 83.061,
["minTime"] = 57.759,
["maxTime"] = 185.999,
["sampleCount"] = 9
},
{
["npcId"] = 72810,
["spellId"] = 148196,
["name"] = "Jab",
["occurrence"] = 4,
["time"] = 83.749,
["minTime"] = 22.371,
["maxTime"] = 152.865,
["sampleCount"] = 9
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 11,
["time"] = 84.7855,
["minTime"] = 51.305,
["maxTime"] = 133.078,
["sampleCount"] = 24
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 5,
["time"] = 84.846,
["minTime"] = 38.225,
["maxTime"] = 227.897,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 3,
["time"] = 84.9515,
["minTime"] = 27.986,
["maxTime"] = 197.509,
["sampleCount"] = 24
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 4,
["time"] = 85.0655,
["minTime"] = 44.759,
["maxTime"] = 181.645,
["sampleCount"] = 24
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 3,
["time"] = 85.7665,
["minTime"] = 48.519,
["maxTime"] = 215.479,
["sampleCount"] = 24
},
{
["npcId"] = 71409,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 6,
["time"] = 85.912,
["minTime"] = 85.912,
["maxTime"] = 85.912,
["sampleCount"] = 1
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 5,
["time"] = 86.3125,
["minTime"] = 56.633,
["maxTime"] = 189.281,
["sampleCount"] = 24
},
{
["npcId"] = 72787,
["spellId"] = 146222,
["name"] = "Breath of Fire",
["occurrence"] = 1,
["time"] = 86.4615,
["minTime"] = 16.666,
["maxTime"] = 160.061,
["sampleCount"] = 12
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 6,
["time"] = 87.201,
["minTime"] = 57.88,
["maxTime"] = 175.539,
["sampleCount"] = 23
},
{
["npcId"] = 73724,
["spellId"] = 148518,
["name"] = "Molten Fist",
["occurrence"] = 3,
["time"] = 87.401,
["minTime"] = 63.106,
["maxTime"] = 191.771,
["sampleCount"] = 6
},
{
["npcId"] = 72810,
["spellId"] = 145746,
["name"] = "Jab",
["occurrence"] = 4,
["time"] = 87.9445,
["minTime"] = 22.768,
["maxTime"] = 151.313,
["sampleCount"] = 6
},
{
["npcId"] = 71395,
["spellId"] = 145288,
["name"] = "Matter Scramble",
["occurrence"] = 2,
["time"] = 88.027,
["minTime"] = 65.549,
["maxTime"] = 157.082,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 3,
["time"] = 88.386,
["minTime"] = 31.54,
["maxTime"] = 200.818,
["sampleCount"] = 24
},
{
["npcId"] = 72810,
["spellId"] = 145746,
["name"] = "Jab",
["occurrence"] = 5,
["time"] = 89.77,
["minTime"] = 23.992,
["maxTime"] = 154.142,
["sampleCount"] = 6
},
{
["npcId"] = 73724,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 4,
["time"] = 89.841,
["minTime"] = 69.899,
["maxTime"] = 197.322,
["sampleCount"] = 3
},
{
["npcId"] = 71393,
["spellId"] = 145461,
["name"] = "Mogu Rune of Power",
["occurrence"] = 1,
["time"] = 90.0295,
["minTime"] = 35.134,
["maxTime"] = 238.376,
["sampleCount"] = 20
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 2,
["time"] = 91.029,
["minTime"] = 54.918,
["maxTime"] = 199.581,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 5,
["time"] = 91.59,
["minTime"] = 54.806,
["maxTime"] = 210.501,
["sampleCount"] = 22
},
{
["npcId"] = 73948,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 3,
["time"] = 91.726,
["minTime"] = 46.359,
["maxTime"] = 224.615,
["sampleCount"] = 15
},
{
["npcId"] = 73725,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 4,
["time"] = 91.756,
["minTime"] = 74.011,
["maxTime"] = 215.152,
["sampleCount"] = 5
},
{
["npcId"] = 73723,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 5,
["time"] = 92.12,
["minTime"] = 92.12,
["maxTime"] = 92.12,
["sampleCount"] = 1
},
{
["npcId"] = 73949,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 5,
["time"] = 92.462,
["minTime"] = 87.937,
["maxTime"] = 96.987,
["sampleCount"] = 2
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 1,
["time"] = 93.338,
["minTime"] = 24.687,
["maxTime"] = 199.744,
["sampleCount"] = 22
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 5,
["time"] = 93.3735,
["minTime"] = 48.557,
["maxTime"] = 222.622,
["sampleCount"] = 24
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 6,
["time"] = 93.661,
["minTime"] = 39.785,
["maxTime"] = 229.522,
["sampleCount"] = 23
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 6,
["time"] = 94.434,
["minTime"] = 56.41,
["maxTime"] = 211.512,
["sampleCount"] = 20
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 4,
["time"] = 94.8835,
["minTime"] = 36.117,
["maxTime"] = 202.056,
["sampleCount"] = 24
},
{
["npcId"] = 72810,
["spellId"] = 145746,
["name"] = "Jab",
["occurrence"] = 6,
["time"] = 95.078,
["minTime"] = 31.391,
["maxTime"] = 158.765,
["sampleCount"] = 2
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 7,
["time"] = 96.1525,
["minTime"] = 43.012,
["maxTime"] = 232.237,
["sampleCount"] = 22
},
{
["npcId"] = 73951,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 4,
["time"] = 96.515,
["minTime"] = 54.402,
["maxTime"] = 232.237,
["sampleCount"] = 12
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 4,
["time"] = 98.7865,
["minTime"] = 39.241,
["maxTime"] = 205.667,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 7,
["time"] = 100.48,
["minTime"] = 58.026,
["maxTime"] = 222.818,
["sampleCount"] = 20
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 22,
["time"] = 102.668,
["minTime"] = 102.668,
["maxTime"] = 102.668,
["sampleCount"] = 1
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 2,
["time"] = 103.083,
["minTime"] = 30.14,
["maxTime"] = 231.453,
["sampleCount"] = 21
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 6,
["time"] = 103.127,
["minTime"] = 53.078,
["maxTime"] = 228.124,
["sampleCount"] = 24
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 12,
["time"] = 103.4285,
["minTime"] = 51.306,
["maxTime"] = 134.688,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 23,
["time"] = 104.283,
["minTime"] = 104.283,
["maxTime"] = 104.283,
["sampleCount"] = 1
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 24,
["time"] = 104.677,
["minTime"] = 104.677,
["maxTime"] = 104.677,
["sampleCount"] = 1
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 7,
["time"] = 104.7745,
["minTime"] = 66.581,
["maxTime"] = 192.45,
["sampleCount"] = 22
},
{
["npcId"] = 71378,
["spellId"] = 144853,
["name"] = "Carnivorous Bite",
["occurrence"] = 3,
["time"] = 106.1395,
["minTime"] = 44.675,
["maxTime"] = 167.604,
["sampleCount"] = 2
},
{
["npcId"] = 73949,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 6,
["time"] = 106.974,
["minTime"] = 106.974,
["maxTime"] = 106.974,
["sampleCount"] = 1
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 2,
["time"] = 107.159,
["minTime"] = 51.033,
["maxTime"] = 243.076,
["sampleCount"] = 19
},
{
["npcId"] = 72810,
["spellId"] = 148196,
["name"] = "Jab",
["occurrence"] = 3,
["time"] = 108.076,
["minTime"] = 20.46,
["maxTime"] = 160.884,
["sampleCount"] = 12
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 5,
["time"] = 108.6335,
["minTime"] = 60.584,
["maxTime"] = 228.14,
["sampleCount"] = 24
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 8,
["time"] = 109.0855,
["minTime"] = 81.996,
["maxTime"] = 199.746,
["sampleCount"] = 22
},
{
["npcId"] = 71385,
["spellId"] = 145712,
["name"] = "Gusting Bomb",
["occurrence"] = 3,
["time"] = 109.376,
["minTime"] = 57,
["maxTime"] = 204.518,
["sampleCount"] = 19
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 25,
["time"] = 110.759,
["minTime"] = 110.759,
["maxTime"] = 110.759,
["sampleCount"] = 1
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 26,
["time"] = 111.159,
["minTime"] = 111.159,
["maxTime"] = 111.159,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 7,
["time"] = 111.761,
["minTime"] = 54.034,
["maxTime"] = 233.632,
["sampleCount"] = 24
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 5,
["time"] = 111.783,
["minTime"] = 64.956,
["maxTime"] = 232.558,
["sampleCount"] = 24
},
{
["npcId"] = 72810,
["spellId"] = 148196,
["name"] = "Jab",
["occurrence"] = 5,
["time"] = 112.359,
["minTime"] = 24.533,
["maxTime"] = 152.504,
["sampleCount"] = 6
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 6,
["time"] = 113.055,
["minTime"] = 69.969,
["maxTime"] = 238.823,
["sampleCount"] = 24
},
{
["npcId"] = 73949,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 4,
["time"] = 115.54,
["minTime"] = 78.238,
["maxTime"] = 219.903,
["sampleCount"] = 11
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 27,
["time"] = 115.626,
["minTime"] = 115.626,
["maxTime"] = 115.626,
["sampleCount"] = 1
},
{
["npcId"] = 71395,
["spellId"] = 142947,
["name"] = "Crimson Reconstitution",
["occurrence"] = 2,
["time"] = 115.8305,
["minTime"] = 73.148,
["maxTime"] = 243.077,
["sampleCount"] = 22
},
{
["npcId"] = 73949,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 7,
["time"] = 116.67,
["minTime"] = 116.67,
["maxTime"] = 116.67,
["sampleCount"] = 1
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 9,
["time"] = 116.7225,
["minTime"] = 83.262,
["maxTime"] = 200.995,
["sampleCount"] = 22
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 6,
["time"] = 117.1125,
["minTime"] = 73.477,
["maxTime"] = 243.081,
["sampleCount"] = 24
},
{
["npcId"] = 71397,
["spellId"] = 145786,
["name"] = "Residue",
["occurrence"] = 2,
["time"] = 118.372,
["minTime"] = 64.001,
["maxTime"] = 243.519,
["sampleCount"] = 21
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 13,
["time"] = 118.439,
["minTime"] = 57.405,
["maxTime"] = 177.476,
["sampleCount"] = 24
},
{
["npcId"] = 71405,
["spellId"] = 145812,
["name"] = "Rage of the Empress",
["occurrence"] = 2,
["time"] = 119.936,
["minTime"] = 65.098,
["maxTime"] = 229.475,
["sampleCount"] = 22
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 7,
["time"] = 120.726,
["minTime"] = 76.35,
["maxTime"] = 246.241,
["sampleCount"] = 23
},
{
["npcId"] = 73725,
["spellId"] = 145998,
["name"] = "Strength of the Stone",
["occurrence"] = 1,
["time"] = 120.812,
["minTime"] = 16.657,
["maxTime"] = 212.643,
["sampleCount"] = 21
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 4,
["time"] = 120.817,
["minTime"] = 64.133,
["maxTime"] = 194.321,
["sampleCount"] = 23
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 8,
["time"] = 121.3985,
["minTime"] = 58.027,
["maxTime"] = 239.068,
["sampleCount"] = 20
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 3,
["time"] = 122.0255,
["minTime"] = 71.212,
["maxTime"] = 236.489,
["sampleCount"] = 20
},
{
["npcId"] = 73725,
["spellId"] = 148582,
["name"] = "Jade Tempest",
["occurrence"] = 3,
["time"] = 122.099,
["minTime"] = 68.441,
["maxTime"] = 248.508,
["sampleCount"] = 10
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 3,
["time"] = 122.325,
["minTime"] = 64.808,
["maxTime"] = 239.585,
["sampleCount"] = 23
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 7,
["time"] = 122.851,
["minTime"] = 80.354,
["maxTime"] = 249.971,
["sampleCount"] = 22
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 14,
["time"] = 122.9585,
["minTime"] = 57.406,
["maxTime"] = 179.106,
["sampleCount"] = 24
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 10,
["time"] = 124.034,
["minTime"] = 84.499,
["maxTime"] = 232.363,
["sampleCount"] = 21
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 15,
["time"] = 124.132,
["minTime"] = 59.03,
["maxTime"] = 180.747,
["sampleCount"] = 24
},
{
["npcId"] = 73725,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 3,
["time"] = 125.7305,
["minTime"] = 59.431,
["maxTime"] = 242.745,
["sampleCount"] = 18
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 16,
["time"] = 125.774,
["minTime"] = 59.031,
["maxTime"] = 181.665,
["sampleCount"] = 24
},
{
["npcId"] = 73949,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 3,
["time"] = 126.6875,
["minTime"] = 47.377,
["maxTime"] = 210.202,
["sampleCount"] = 18
},
{
["npcId"] = 71378,
["spellId"] = 144853,
["name"] = "Carnivorous Bite",
["occurrence"] = 2,
["time"] = 128.632,
["minTime"] = 44.265,
["maxTime"] = 242.27,
["sampleCount"] = 4
},
{
["npcId"] = 73725,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 1,
["time"] = 129.613,
["minTime"] = 24.003,
["maxTime"] = 220.026,
["sampleCount"] = 21
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 17,
["time"] = 130.9775,
["minTime"] = 98.28,
["maxTime"] = 224.456,
["sampleCount"] = 24
},
{
["npcId"] = 73949,
["spellId"] = 148762,
["name"] = "Pheromone Cloud",
["occurrence"] = 1,
["time"] = 133.8245,
["minTime"] = 24.004,
["maxTime"] = 219.592,
["sampleCount"] = 22
},
{
["npcId"] = 72810,
["spellId"] = 148196,
["name"] = "Jab",
["occurrence"] = 2,
["time"] = 134.028,
["minTime"] = 17.234,
["maxTime"] = 158.061,
["sampleCount"] = 15
},
{
["npcId"] = 73723,
["spellId"] = 145998,
["name"] = "Strength of the Stone",
["occurrence"] = 1,
["time"] = 134.6975,
["minTime"] = 15.774,
["maxTime"] = 180.465,
["sampleCount"] = 22
},
{
["npcId"] = 72810,
["spellId"] = 146180,
["name"] = "Gusting Crane Kick",
["occurrence"] = 2,
["time"] = 134.997,
["minTime"] = 11.804,
["maxTime"] = 188.642,
["sampleCount"] = 15
},
{
["npcId"] = 71408,
["spellId"] = 145998,
["name"] = "Strength of the Stone",
["occurrence"] = 1,
["time"] = 135.0535,
["minTime"] = 15.46,
["maxTime"] = 183.933,
["sampleCount"] = 22
},
{
["npcId"] = 73725,
["spellId"] = 148582,
["name"] = "Jade Tempest",
["occurrence"] = 1,
["time"] = 135.378,
["minTime"] = 29.761,
["maxTime"] = 225.803,
["sampleCount"] = 21
},
{
["npcId"] = 72810,
["spellId"] = 145746,
["name"] = "Jab",
["occurrence"] = 2,
["time"] = 135.4855,
["minTime"] = 18.16,
["maxTime"] = 162.495,
["sampleCount"] = 16
},
{
["npcId"] = 73949,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 1,
["time"] = 135.865,
["minTime"] = 25.253,
["maxTime"] = 222.06,
["sampleCount"] = 22
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 8,
["time"] = 137.88,
["minTime"] = 77.938,
["maxTime"] = 230.331,
["sampleCount"] = 21
},
{
["npcId"] = 72810,
["spellId"] = 145746,
["name"] = "Jab",
["occurrence"] = 3,
["time"] = 137.956,
["minTime"] = 20.733,
["maxTime"] = 154.664,
["sampleCount"] = 11
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 9,
["time"] = 138.018,
["minTime"] = 72.218,
["maxTime"] = 210.988,
["sampleCount"] = 19
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 9,
["time"] = 138.24,
["minTime"] = 65.724,
["maxTime"] = 228.354,
["sampleCount"] = 15
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 8,
["time"] = 139.96,
["minTime"] = 55.384,
["maxTime"] = 235.471,
["sampleCount"] = 22
},
{
["npcId"] = 71395,
["spellId"] = 145288,
["name"] = "Matter Scramble",
["occurrence"] = 3,
["time"] = 139.992,
["minTime"] = 71.707,
["maxTime"] = 199.177,
["sampleCount"] = 22
},
{
["npcId"] = 72810,
["spellId"] = 146180,
["name"] = "Gusting Crane Kick",
["occurrence"] = 3,
["time"] = 140.54,
["minTime"] = 29.225,
["maxTime"] = 150.375,
["sampleCount"] = 11
},
{
["npcId"] = 73725,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 2,
["time"] = 140.932,
["minTime"] = 35.328,
["maxTime"] = 231.399,
["sampleCount"] = 21
},
{
["npcId"] = 71408,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 1,
["time"] = 141.223,
["minTime"] = 21.685,
["maxTime"] = 190.531,
["sampleCount"] = 22
},
{
["npcId"] = 72828,
["spellId"] = 146253,
["name"] = "Path of Blossoms",
["occurrence"] = 2,
["time"] = 141.4135,
["minTime"] = 16.469,
["maxTime"] = 172.807,
["sampleCount"] = 12
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 8,
["time"] = 141.529,
["minTime"] = 81.97,
["maxTime"] = 233.882,
["sampleCount"] = 21
},
{
["npcId"] = 73723,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 1,
["time"] = 141.603,
["minTime"] = 22.411,
["maxTime"] = 188.481,
["sampleCount"] = 22
},
{
["npcId"] = 73948,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 4,
["time"] = 142.02,
["minTime"] = 97.258,
["maxTime"] = 234.335,
["sampleCount"] = 8
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 8,
["time"] = 144.134,
["minTime"] = 58.601,
["maxTime"] = 226.043,
["sampleCount"] = 23
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 18,
["time"] = 144.503,
["minTime"] = 98.281,
["maxTime"] = 224.46,
["sampleCount"] = 24
},
{
["npcId"] = 72828,
["spellId"] = 146253,
["name"] = "Path of Blossoms",
["occurrence"] = 3,
["time"] = 146.554,
["minTime"] = 123.544,
["maxTime"] = 201.138,
["sampleCount"] = 5
},
{
["npcId"] = 73723,
["spellId"] = 148515,
["name"] = "Shadow Volley",
["occurrence"] = 1,
["time"] = 147.5565,
["minTime"] = 27.768,
["maxTime"] = 194.227,
["sampleCount"] = 22
},
{
["npcId"] = 71408,
["spellId"] = 148513,
["name"] = "Fracture",
["occurrence"] = 1,
["time"] = 147.701,
["minTime"] = 27.469,
["maxTime"] = 196.295,
["sampleCount"] = 22
},
{
["npcId"] = 72810,
["spellId"] = 146180,
["name"] = "Gusting Crane Kick",
["occurrence"] = 4,
["time"] = 148.539,
["minTime"] = 36.773,
["maxTime"] = 161.008,
["sampleCount"] = 3
},
{
["npcId"] = 72810,
["spellId"] = 148196,
["name"] = "Jab",
["occurrence"] = 6,
["time"] = 149.211,
["minTime"] = 25.619,
["maxTime"] = 155.731,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 9,
["time"] = 150.524,
["minTime"] = 59.518,
["maxTime"] = 218.026,
["sampleCount"] = 22
},
{
["npcId"] = 71409,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 5,
["time"] = 151.1135,
["minTime"] = 76.195,
["maxTime"] = 226.032,
["sampleCount"] = 2
},
{
["npcId"] = 73725,
["spellId"] = 148582,
["name"] = "Jade Tempest",
["occurrence"] = 2,
["time"] = 151.4295,
["minTime"] = 55.21,
["maxTime"] = 237.155,
["sampleCount"] = 20
},
{
["npcId"] = 71408,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 2,
["time"] = 152.729,
["minTime"] = 34.352,
["maxTime"] = 204.717,
["sampleCount"] = 22
},
{
["npcId"] = 73949,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 2,
["time"] = 153.266,
["minTime"] = 37.65,
["maxTime"] = 231.798,
["sampleCount"] = 21
},
{
["npcId"] = 73723,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 2,
["time"] = 157.098,
["minTime"] = 35.734,
["maxTime"] = 199.803,
["sampleCount"] = 19
},
{
["npcId"] = 71409,
["spellId"] = 148762,
["name"] = "Pheromone Cloud",
["occurrence"] = 1,
["time"] = 157.9845,
["minTime"] = 24.284,
["maxTime"] = 217.354,
["sampleCount"] = 20
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 28,
["time"] = 158.532,
["minTime"] = 158.532,
["maxTime"] = 158.532,
["sampleCount"] = 1
},
{
["npcId"] = 71385,
["spellId"] = 145712,
["name"] = "Gusting Bomb",
["occurrence"] = 4,
["time"] = 159.1685,
["minTime"] = 88.372,
["maxTime"] = 238.969,
["sampleCount"] = 16
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 10,
["time"] = 159.223,
["minTime"] = 73.82,
["maxTime"] = 235.727,
["sampleCount"] = 19
},
{
["npcId"] = 71409,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 1,
["time"] = 159.2355,
["minTime"] = 25.525,
["maxTime"] = 218.591,
["sampleCount"] = 20
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 9,
["time"] = 159.237,
["minTime"] = 79.111,
["maxTime"] = 235.925,
["sampleCount"] = 21
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 3,
["time"] = 159.389,
["minTime"] = 84.506,
["maxTime"] = 201.386,
["sampleCount"] = 22
},
{
["npcId"] = 72787,
["spellId"] = 146222,
["name"] = "Breath of Fire",
["occurrence"] = 2,
["time"] = 160.2725,
["minTime"] = 152.985,
["maxTime"] = 167.56,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 10,
["time"] = 161.115,
["minTime"] = 64.107,
["maxTime"] = 226.262,
["sampleCount"] = 20
},
{
["npcId"] = 71409,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 4,
["time"] = 161.3535,
["minTime"] = 66.512,
["maxTime"] = 234.321,
["sampleCount"] = 8
},
{
["npcId"] = 71393,
["spellId"] = 142934,
["name"] = "Torment",
["occurrence"] = 3,
["time"] = 161.448,
["minTime"] = 72.037,
["maxTime"] = 202.922,
["sampleCount"] = 23
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 11,
["time"] = 161.97,
["minTime"] = 100.868,
["maxTime"] = 240.59,
["sampleCount"] = 17
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 4,
["time"] = 162.75,
["minTime"] = 80.151,
["maxTime"] = 237.748,
["sampleCount"] = 16
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 9,
["time"] = 163.1,
["minTime"] = 82.782,
["maxTime"] = 239.549,
["sampleCount"] = 21
},
{
["npcId"] = 71408,
["spellId"] = 148513,
["name"] = "Fracture",
["occurrence"] = 2,
["time"] = 163.365,
["minTime"] = 43.176,
["maxTime"] = 210.862,
["sampleCount"] = 19
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 12,
["time"] = 164.155,
["minTime"] = 104.129,
["maxTime"] = 251.976,
["sampleCount"] = 15
},
{
["npcId"] = 71393,
["spellId"] = 145461,
["name"] = "Mogu Rune of Power",
["occurrence"] = 2,
["time"] = 164.6075,
["minTime"] = 70.765,
["maxTime"] = 229.52,
["sampleCount"] = 14
},
{
["npcId"] = 73723,
["spellId"] = 148515,
["name"] = "Shadow Volley",
["occurrence"] = 2,
["time"] = 164.622,
["minTime"] = 41.507,
["maxTime"] = 207.051,
["sampleCount"] = 18
},
{
["npcId"] = 73725,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 5,
["time"] = 164.7955,
["minTime"] = 103.085,
["maxTime"] = 226.506,
["sampleCount"] = 2
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 10,
["time"] = 165.243,
["minTime"] = 76.754,
["maxTime"] = 195.663,
["sampleCount"] = 12
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 21,
["time"] = 166.2135,
["minTime"] = 99.816,
["maxTime"] = 232.611,
["sampleCount"] = 2
},
{
["npcId"] = 73723,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 3,
["time"] = 168.449,
["minTime"] = 69.405,
["maxTime"] = 211.167,
["sampleCount"] = 11
},
{
["npcId"] = 71409,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 2,
["time"] = 168.635,
["minTime"] = 35.244,
["maxTime"] = 227.882,
["sampleCount"] = 20
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 29,
["time"] = 169.033,
["minTime"] = 169.033,
["maxTime"] = 169.033,
["sampleCount"] = 1
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 19,
["time"] = 169.0825,
["minTime"] = 104.364,
["maxTime"] = 226.093,
["sampleCount"] = 24
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 5,
["time"] = 169.8485,
["minTime"] = 72.718,
["maxTime"] = 230.39,
["sampleCount"] = 22
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 30,
["time"] = 169.857,
["minTime"] = 169.857,
["maxTime"] = 169.857,
["sampleCount"] = 1
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 21,
["time"] = 169.933,
["minTime"] = 104.366,
["maxTime"] = 237.714,
["sampleCount"] = 23
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 4,
["time"] = 170.1595,
["minTime"] = 90.87,
["maxTime"] = 231.498,
["sampleCount"] = 18
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 20,
["time"] = 170.306,
["minTime"] = 104.365,
["maxTime"] = 227.031,
["sampleCount"] = 24
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 31,
["time"] = 170.667,
["minTime"] = 170.667,
["maxTime"] = 170.667,
["sampleCount"] = 1
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 11,
["time"] = 171.428,
["minTime"] = 106.628,
["maxTime"] = 241.337,
["sampleCount"] = 19
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 11,
["time"] = 171.769,
["minTime"] = 78.759,
["maxTime"] = 206.968,
["sampleCount"] = 11
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 5,
["time"] = 172.345,
["minTime"] = 103.863,
["maxTime"] = 233.319,
["sampleCount"] = 12
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 22,
["time"] = 172.538,
["minTime"] = 104.367,
["maxTime"] = 239.347,
["sampleCount"] = 22
},
{
["npcId"] = 71405,
["spellId"] = 145812,
["name"] = "Rage of the Empress",
["occurrence"] = 3,
["time"] = 173.229,
["minTime"] = 91.339,
["maxTime"] = 242.096,
["sampleCount"] = 15
},
{
["npcId"] = 71408,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 3,
["time"] = 173.771,
["minTime"] = 48.752,
["maxTime"] = 216.475,
["sampleCount"] = 15
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 10,
["time"] = 174.8205,
["minTime"] = 81.844,
["maxTime"] = 240.152,
["sampleCount"] = 20
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 12,
["time"] = 175.15,
["minTime"] = 107.889,
["maxTime"] = 242.606,
["sampleCount"] = 19
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 23,
["time"] = 176.346,
["minTime"] = 105.991,
["maxTime"] = 239.348,
["sampleCount"] = 21
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 13,
["time"] = 176.395,
["minTime"] = 115.477,
["maxTime"] = 243.843,
["sampleCount"] = 17
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 24,
["time"] = 176.966,
["minTime"] = 105.992,
["maxTime"] = 240.948,
["sampleCount"] = 21
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 10,
["time"] = 178.3105,
["minTime"] = 86.017,
["maxTime"] = 244.403,
["sampleCount"] = 20
},
{
["npcId"] = 73725,
["spellId"] = 148582,
["name"] = "Jade Tempest",
["occurrence"] = 4,
["time"] = 178.422,
["minTime"] = 98.699,
["maxTime"] = 220.922,
["sampleCount"] = 3
},
{
["npcId"] = 71408,
["spellId"] = 148513,
["name"] = "Fracture",
["occurrence"] = 3,
["time"] = 179.374,
["minTime"] = 59.594,
["maxTime"] = 215.991,
["sampleCount"] = 7
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 4,
["time"] = 180.5575,
["minTime"] = 92.6,
["maxTime"] = 219.72,
["sampleCount"] = 20
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 32,
["time"] = 181.988,
["minTime"] = 181.988,
["maxTime"] = 181.988,
["sampleCount"] = 1
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 6,
["time"] = 182.027,
["minTime"] = 154.301,
["maxTime"] = 236.577,
["sampleCount"] = 7
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 18,
["time"] = 182.762,
["minTime"] = 176.52,
["maxTime"] = 229.534,
["sampleCount"] = 3
},
{
["npcId"] = 71395,
["spellId"] = 142947,
["name"] = "Crimson Reconstitution",
["occurrence"] = 3,
["time"] = 183.5835,
["minTime"] = 83.254,
["maxTime"] = 234.852,
["sampleCount"] = 14
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 13,
["time"] = 183.888,
["minTime"] = 107.805,
["maxTime"] = 237.703,
["sampleCount"] = 13
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 14,
["time"] = 183.94,
["minTime"] = 116.726,
["maxTime"] = 211.241,
["sampleCount"] = 13
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 27,
["time"] = 185.6205,
["minTime"] = 151.415,
["maxTime"] = 227.5,
["sampleCount"] = 14
},
{
["npcId"] = 71395,
["spellId"] = 145288,
["name"] = "Matter Scramble",
["occurrence"] = 4,
["time"] = 186.278,
["minTime"] = 81.74,
["maxTime"] = 227.247,
["sampleCount"] = 19
},
{
["npcId"] = 73723,
["spellId"] = 148515,
["name"] = "Shadow Volley",
["occurrence"] = 3,
["time"] = 187.1835,
["minTime"] = 75.165,
["maxTime"] = 216.929,
["sampleCount"] = 10
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 22,
["time"] = 187.867,
["minTime"] = 187.867,
["maxTime"] = 187.867,
["sampleCount"] = 1
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 12,
["time"] = 188.0185,
["minTime"] = 79.984,
["maxTime"] = 206.969,
["sampleCount"] = 10
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 14,
["time"] = 188.793,
["minTime"] = 111.061,
["maxTime"] = 229.266,
["sampleCount"] = 12
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 5,
["time"] = 189.448,
["minTime"] = 90.62,
["maxTime"] = 248.054,
["sampleCount"] = 13
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 15,
["time"] = 189.79,
["minTime"] = 117.965,
["maxTime"] = 219.66,
["sampleCount"] = 12
},
{
["npcId"] = 73948,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 5,
["time"] = 190.31,
["minTime"] = 107.393,
["maxTime"] = 244.084,
["sampleCount"] = 5
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 26,
["time"] = 190.629,
["minTime"] = 149.754,
["maxTime"] = 226.186,
["sampleCount"] = 17
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 5,
["time"] = 190.785,
["minTime"] = 113.235,
["maxTime"] = 239.706,
["sampleCount"] = 4
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 23,
["time"] = 191.09,
["minTime"] = 191.09,
["maxTime"] = 191.09,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 11,
["time"] = 191.3455,
["minTime"] = 79.936,
["maxTime"] = 238.535,
["sampleCount"] = 20
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 29,
["time"] = 192.253,
["minTime"] = 151.417,
["maxTime"] = 254.807,
["sampleCount"] = 13
},
{
["npcId"] = 71397,
["spellId"] = 145786,
["name"] = "Residue",
["occurrence"] = 3,
["time"] = 193.711,
["minTime"] = 101.726,
["maxTime"] = 238.275,
["sampleCount"] = 15
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 13,
["time"] = 194.095,
["minTime"] = 81.595,
["maxTime"] = 219.502,
["sampleCount"] = 10
},
{
["npcId"] = 71405,
["spellId"] = 145812,
["name"] = "Rage of the Empress",
["occurrence"] = 4,
["time"] = 194.29,
["minTime"] = 121.805,
["maxTime"] = 247.428,
["sampleCount"] = 9
},
{
["npcId"] = 71408,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 4,
["time"] = 195.416,
["minTime"] = 172.429,
["maxTime"] = 217.988,
["sampleCount"] = 4
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 15,
["time"] = 195.599,
["minTime"] = 88.478,
["maxTime"] = 230.83,
["sampleCount"] = 9
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 25,
["time"] = 195.7155,
["minTime"] = 116.094,
["maxTime"] = 240.949,
["sampleCount"] = 20
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 33,
["time"] = 196.55,
["minTime"] = 196.55,
["maxTime"] = 196.55,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 12,
["time"] = 196.615,
["minTime"] = 85.448,
["maxTime"] = 244.021,
["sampleCount"] = 19
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 7,
["time"] = 197.384,
["minTime"] = 104.764,
["maxTime"] = 235.666,
["sampleCount"] = 5
},
{
["npcId"] = 71393,
["spellId"] = 142934,
["name"] = "Torment",
["occurrence"] = 4,
["time"] = 197.69,
["minTime"] = 151.363,
["maxTime"] = 227.464,
["sampleCount"] = 20
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 16,
["time"] = 197.9155,
["minTime"] = 186.076,
["maxTime"] = 220.928,
["sampleCount"] = 12
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 6,
["time"] = 199.144,
["minTime"] = 116.176,
["maxTime"] = 236.632,
["sampleCount"] = 21
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 6,
["time"] = 199.454,
["minTime"] = 103.531,
["maxTime"] = 230.015,
["sampleCount"] = 9
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 7,
["time"] = 199.608,
["minTime"] = 170.237,
["maxTime"] = 220.915,
["sampleCount"] = 3
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 8,
["time"] = 199.749,
["minTime"] = 194.372,
["maxTime"] = 227.257,
["sampleCount"] = 3
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 14,
["time"] = 199.755,
["minTime"] = 82.002,
["maxTime"] = 220.31,
["sampleCount"] = 10
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 28,
["time"] = 199.965,
["minTime"] = 151.416,
["maxTime"] = 227.501,
["sampleCount"] = 14
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 16,
["time"] = 200.078,
["minTime"] = 89.697,
["maxTime"] = 227.64,
["sampleCount"] = 6
},
{
["npcId"] = 71385,
["spellId"] = 145712,
["name"] = "Gusting Bomb",
["occurrence"] = 5,
["time"] = 200.234,
["minTime"] = 111.06,
["maxTime"] = 231.361,
["sampleCount"] = 11
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 11,
["time"] = 200.8035,
["minTime"] = 88.835,
["maxTime"] = 248.113,
["sampleCount"] = 20
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 4,
["time"] = 202.235,
["minTime"] = 106.304,
["maxTime"] = 234.38,
["sampleCount"] = 7
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 3,
["time"] = 202.373,
["minTime"] = 85.757,
["maxTime"] = 231.895,
["sampleCount"] = 15
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 13,
["time"] = 202.717,
["minTime"] = 90.929,
["maxTime"] = 240.918,
["sampleCount"] = 18
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 7,
["time"] = 203.108,
["minTime"] = 124.566,
["maxTime"] = 238.5,
["sampleCount"] = 15
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 5,
["time"] = 203.12,
["minTime"] = 138.386,
["maxTime"] = 244.877,
["sampleCount"] = 15
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 11,
["time"] = 204.377,
["minTime"] = 92.481,
["maxTime"] = 251.284,
["sampleCount"] = 20
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 17,
["time"] = 204.566,
["minTime"] = 90.088,
["maxTime"] = 208.287,
["sampleCount"] = 5
},
{
["npcId"] = 71393,
["spellId"] = 145461,
["name"] = "Mogu Rune of Power",
["occurrence"] = 3,
["time"] = 204.705,
["minTime"] = 122.821,
["maxTime"] = 235.075,
["sampleCount"] = 6
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 11,
["time"] = 205.127,
["minTime"] = 205.127,
["maxTime"] = 205.127,
["sampleCount"] = 1
},
{
["npcId"] = 71409,
["spellId"] = 145996,
["name"] = "Set to Blow",
["occurrence"] = 3,
["time"] = 206.087,
["minTime"] = 44.963,
["maxTime"] = 239.497,
["sampleCount"] = 16
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 31,
["time"] = 207.158,
["minTime"] = 153.021,
["maxTime"] = 256.423,
["sampleCount"] = 11
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 8,
["time"] = 207.4035,
["minTime"] = 127.795,
["maxTime"] = 248.11,
["sampleCount"] = 10
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 34,
["time"] = 207.481,
["minTime"] = 207.481,
["maxTime"] = 207.481,
["sampleCount"] = 1
},
{
["npcId"] = 71385,
["spellId"] = 145712,
["name"] = "Gusting Bomb",
["occurrence"] = 6,
["time"] = 208.224,
["minTime"] = 161.713,
["maxTime"] = 237.546,
["sampleCount"] = 6
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 6,
["time"] = 208.421,
["minTime"] = 187.972,
["maxTime"] = 225.381,
["sampleCount"] = 3
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 36,
["time"] = 208.594,
["minTime"] = 198.353,
["maxTime"] = 227.615,
["sampleCount"] = 6
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 35,
["time"] = 208.79,
["minTime"] = 198.352,
["maxTime"] = 239.209,
["sampleCount"] = 7
},
{
["npcId"] = 73723,
["spellId"] = 145489,
["name"] = "Return to Stone",
["occurrence"] = 4,
["time"] = 208.793,
["minTime"] = 80.744,
["maxTime"] = 222.505,
["sampleCount"] = 7
},
{
["npcId"] = 71393,
["spellId"] = 142934,
["name"] = "Torment",
["occurrence"] = 5,
["time"] = 208.927,
["minTime"] = 191.65,
["maxTime"] = 246.872,
["sampleCount"] = 13
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 30,
["time"] = 209.303,
["minTime"] = 151.418,
["maxTime"] = 254.808,
["sampleCount"] = 13
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 37,
["time"] = 209.403,
["minTime"] = 198.354,
["maxTime"] = 227.616,
["sampleCount"] = 6
},
{
["npcId"] = 71395,
["spellId"] = 142947,
["name"] = "Crimson Reconstitution",
["occurrence"] = 4,
["time"] = 209.8675,
["minTime"] = 143.592,
["maxTime"] = 247.093,
["sampleCount"] = 8
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 17,
["time"] = 209.906,
["minTime"] = 192.058,
["maxTime"] = 222.173,
["sampleCount"] = 12
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 21,
["time"] = 210.027,
["minTime"] = 184.443,
["maxTime"] = 235.611,
["sampleCount"] = 2
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 18,
["time"] = 210.386,
["minTime"] = 91.307,
["maxTime"] = 219.243,
["sampleCount"] = 4
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 12,
["time"] = 210.7655,
["minTime"] = 99.815,
["maxTime"] = 257.013,
["sampleCount"] = 18
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 32,
["time"] = 210.926,
["minTime"] = 153.022,
["maxTime"] = 256.424,
["sampleCount"] = 11
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 12,
["time"] = 211.256,
["minTime"] = 96.236,
["maxTime"] = 257.858,
["sampleCount"] = 19
},
{
["npcId"] = 71395,
["spellId"] = 145288,
["name"] = "Matter Scramble",
["occurrence"] = 6,
["time"] = 211.837,
["minTime"] = 135.993,
["maxTime"] = 256.946,
["sampleCount"] = 6
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 34,
["time"] = 211.909,
["minTime"] = 162.996,
["maxTime"] = 258.044,
["sampleCount"] = 8
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 19,
["time"] = 211.931,
["minTime"] = 176.521,
["maxTime"] = 230.74,
["sampleCount"] = 3
},
{
["npcId"] = 71405,
["spellId"] = 145812,
["name"] = "Rage of the Empress",
["occurrence"] = 5,
["time"] = 211.969,
["minTime"] = 148.085,
["maxTime"] = 229.75,
["sampleCount"] = 5
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 16,
["time"] = 212.423,
["minTime"] = 101.919,
["maxTime"] = 251.502,
["sampleCount"] = 13
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 18,
["time"] = 212.6445,
["minTime"] = 193.313,
["maxTime"] = 222.968,
["sampleCount"] = 10
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 20,
["time"] = 212.692,
["minTime"] = 114.148,
["maxTime"] = 227.621,
["sampleCount"] = 3
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 38,
["time"] = 212.717,
["minTime"] = 198.355,
["maxTime"] = 254.092,
["sampleCount"] = 6
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 15,
["time"] = 212.749,
["minTime"] = 98.831,
["maxTime"] = 248.045,
["sampleCount"] = 16
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 14,
["time"] = 213.4205,
["minTime"] = 96.419,
["maxTime"] = 242.527,
["sampleCount"] = 18
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 39,
["time"] = 213.528,
["minTime"] = 199.997,
["maxTime"] = 254.093,
["sampleCount"] = 6
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 10,
["time"] = 213.672,
["minTime"] = 213.672,
["maxTime"] = 213.672,
["sampleCount"] = 1
},
{
["npcId"] = 73723,
["spellId"] = 148515,
["name"] = "Shadow Volley",
["occurrence"] = 4,
["time"] = 213.948,
["minTime"] = 86.515,
["maxTime"] = 219.901,
["sampleCount"] = 3
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 33,
["time"] = 215.028,
["minTime"] = 162.995,
["maxTime"] = 258.043,
["sampleCount"] = 9
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 20,
["time"] = 215.185,
["minTime"] = 179.772,
["maxTime"] = 231.669,
["sampleCount"] = 3
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 9,
["time"] = 216.457,
["minTime"] = 156.936,
["maxTime"] = 242.442,
["sampleCount"] = 5
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 19,
["time"] = 217.017,
["minTime"] = 92.938,
["maxTime"] = 230.588,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 17,
["time"] = 217.097,
["minTime"] = 104.335,
["maxTime"] = 252.077,
["sampleCount"] = 11
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 18,
["time"] = 217.545,
["minTime"] = 108.646,
["maxTime"] = 238.141,
["sampleCount"] = 9
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 20,
["time"] = 217.589,
["minTime"] = 129.624,
["maxTime"] = 242.967,
["sampleCount"] = 3
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 10,
["time"] = 217.614,
["minTime"] = 160.028,
["maxTime"] = 248.86,
["sampleCount"] = 4
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 6,
["time"] = 217.8475,
["minTime"] = 156.229,
["maxTime"] = 243.854,
["sampleCount"] = 8
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 27,
["time"] = 217.885,
["minTime"] = 217.885,
["maxTime"] = 217.885,
["sampleCount"] = 1
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 7,
["time"] = 218.152,
["minTime"] = 218.152,
["maxTime"] = 218.152,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 21,
["time"] = 218.181,
["minTime"] = 119.634,
["maxTime"] = 233.122,
["sampleCount"] = 3
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 8,
["time"] = 218.9235,
["minTime"] = 218.82,
["maxTime"] = 219.027,
["sampleCount"] = 2
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 15,
["time"] = 219.832,
["minTime"] = 146.8,
["maxTime"] = 234.921,
["sampleCount"] = 11
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 13,
["time"] = 219.9195,
["minTime"] = 106.52,
["maxTime"] = 254.082,
["sampleCount"] = 18
},
{
["npcId"] = 71380,
["spellId"] = 144922,
["name"] = "Harden Flesh",
["occurrence"] = 8,
["time"] = 220.161,
["minTime"] = 220.161,
["maxTime"] = 220.161,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 20,
["time"] = 221.052,
["minTime"] = 132.989,
["maxTime"] = 247.125,
["sampleCount"] = 3
},
{
["npcId"] = 71393,
["spellId"] = 145461,
["name"] = "Mogu Rune of Power",
["occurrence"] = 4,
["time"] = 221.204,
["minTime"] = 221.204,
["maxTime"] = 221.204,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 16,
["time"] = 221.231,
["minTime"] = 119.705,
["maxTime"] = 255.707,
["sampleCount"] = 12
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 26,
["time"] = 222.07,
["minTime"] = 222.07,
["maxTime"] = 222.07,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 16,
["time"] = 222.357,
["minTime"] = 123.259,
["maxTime"] = 259.759,
["sampleCount"] = 10
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 19,
["time"] = 222.536,
["minTime"] = 202.254,
["maxTime"] = 237.723,
["sampleCount"] = 7
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 17,
["time"] = 222.868,
["minTime"] = 120.779,
["maxTime"] = 261.086,
["sampleCount"] = 11
},
{
["npcId"] = 71395,
["spellId"] = 145288,
["name"] = "Matter Scramble",
["occurrence"] = 5,
["time"] = 223.1805,
["minTime"] = 91.467,
["maxTime"] = 240.741,
["sampleCount"] = 16
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 14,
["time"] = 223.185,
["minTime"] = 117.59,
["maxTime"] = 256.558,
["sampleCount"] = 17
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 22,
["time"] = 223.527,
["minTime"] = 193.794,
["maxTime"] = 238.626,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 15,
["time"] = 223.5435,
["minTime"] = 118.806,
["maxTime"] = 260.972,
["sampleCount"] = 14
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 27,
["time"] = 223.553,
["minTime"] = 223.553,
["maxTime"] = 223.553,
["sampleCount"] = 1
},
{
["npcId"] = 71383,
["spellId"] = 145692,
["name"] = "Enrage",
["occurrence"] = 9,
["time"] = 223.68,
["minTime"] = 223.68,
["maxTime"] = 223.68,
["sampleCount"] = 1
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 40,
["time"] = 223.9545,
["minTime"] = 199.999,
["maxTime"] = 255.707,
["sampleCount"] = 6
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 13,
["time"] = 223.988,
["minTime"] = 110.321,
["maxTime"] = 257.84,
["sampleCount"] = 18
},
{
["npcId"] = 71395,
["spellId"] = 145288,
["name"] = "Matter Scramble",
["occurrence"] = 7,
["time"] = 224.0595,
["minTime"] = 195.896,
["maxTime"] = 228.611,
["sampleCount"] = 4
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 14,
["time"] = 224.087,
["minTime"] = 113.899,
["maxTime"] = 255.175,
["sampleCount"] = 18
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 16,
["time"] = 224.104,
["minTime"] = 160.07,
["maxTime"] = 234.335,
["sampleCount"] = 8
},
{
["npcId"] = 71408,
["spellId"] = 148513,
["name"] = "Fracture",
["occurrence"] = 4,
["time"] = 224.116,
["minTime"] = 224.116,
["maxTime"] = 224.116,
["sampleCount"] = 1
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 11,
["time"] = 224.635,
["minTime"] = 224.635,
["maxTime"] = 224.635,
["sampleCount"] = 1
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 8,
["time"] = 225.443,
["minTime"] = 225.443,
["maxTime"] = 225.443,
["sampleCount"] = 1
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 20,
["time"] = 225.48,
["minTime"] = 202.989,
["maxTime"] = 238.977,
["sampleCount"] = 7
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 22,
["time"] = 225.535,
["minTime"] = 205.49,
["maxTime"] = 238.742,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 17,
["time"] = 225.543,
["minTime"] = 124.483,
["maxTime"] = 256.611,
["sampleCount"] = 8
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 21,
["time"] = 225.5915,
["minTime"] = 204.263,
["maxTime"] = 240.235,
["sampleCount"] = 6
},
{
["npcId"] = 71405,
["spellId"] = 145812,
["name"] = "Rage of the Empress",
["occurrence"] = 6,
["time"] = 225.6675,
["minTime"] = 216.67,
["maxTime"] = 245.943,
["sampleCount"] = 4
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 15,
["time"] = 225.718,
["minTime"] = 115.747,
["maxTime"] = 260.203,
["sampleCount"] = 16
},
{
["npcId"] = 71380,
["spellId"] = 144923,
["name"] = "Earthen Shard",
["occurrence"] = 9,
["time"] = 225.8295,
["minTime"] = 203.533,
["maxTime"] = 248.126,
["sampleCount"] = 2
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 23,
["time"] = 226.171,
["minTime"] = 219.197,
["maxTime"] = 233.145,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 21,
["time"] = 226.22,
["minTime"] = 140.799,
["maxTime"] = 244.772,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 25,
["time"] = 226.5665,
["minTime"] = 206.877,
["maxTime"] = 246.256,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 19,
["time"] = 227.0035,
["minTime"] = 109.868,
["maxTime"] = 243.622,
["sampleCount"] = 6
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 27,
["time"] = 227.329,
["minTime"] = 227.329,
["maxTime"] = 227.329,
["sampleCount"] = 1
},
{
["npcId"] = 71397,
["spellId"] = 145786,
["name"] = "Residue",
["occurrence"] = 4,
["time"] = 227.483,
["minTime"] = 149.122,
["maxTime"] = 247.72,
["sampleCount"] = 4
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 9,
["time"] = 227.512,
["minTime"] = 227.512,
["maxTime"] = 227.512,
["sampleCount"] = 1
},
{
["npcId"] = 71385,
["spellId"] = 145702,
["name"] = "Throw Explosives",
["occurrence"] = 17,
["time"] = 227.535,
["minTime"] = 163.248,
["maxTime"] = 242.461,
["sampleCount"] = 7
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 28,
["time"] = 227.757,
["minTime"] = 227.757,
["maxTime"] = 227.757,
["sampleCount"] = 1
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 20,
["time"] = 228.399,
["minTime"] = 93.349,
["maxTime"] = 230.984,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 23,
["time"] = 228.952,
["minTime"] = 199.257,
["maxTime"] = 240.777,
["sampleCount"] = 3
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 41,
["time"] = 229.3755,
["minTime"] = 200,
["maxTime"] = 255.708,
["sampleCount"] = 4
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 21,
["time"] = 229.571,
["minTime"] = 145.166,
["maxTime"] = 248.335,
["sampleCount"] = 3
},
{
["npcId"] = 71393,
["spellId"] = 142934,
["name"] = "Torment",
["occurrence"] = 6,
["time"] = 229.688,
["minTime"] = 222.358,
["maxTime"] = 246.815,
["sampleCount"] = 4
},
{
["npcId"] = 71397,
["spellId"] = 142539,
["name"] = "Mantid Swarm",
["occurrence"] = 7,
["time"] = 229.804,
["minTime"] = 208.049,
["maxTime"] = 236.729,
["sampleCount"] = 4
},
{
["npcId"] = 71395,
["spellId"] = 142947,
["name"] = "Crimson Reconstitution",
["occurrence"] = 5,
["time"] = 230.2435,
["minTime"] = 220.985,
["maxTime"] = 231.48,
["sampleCount"] = 4
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 35,
["time"] = 230.586,
["minTime"] = 230.586,
["maxTime"] = 230.586,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 26,
["time"] = 231.005,
["minTime"] = 212.387,
["maxTime"] = 249.623,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 22,
["time"] = 231.288,
["minTime"] = 204.105,
["maxTime"] = 251.876,
["sampleCount"] = 3
},
{
["npcId"] = 71393,
["spellId"] = 145230,
["name"] = "Forbidden Magic",
["occurrence"] = 12,
["time"] = 231.484,
["minTime"] = 231.484,
["maxTime"] = 231.484,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 18,
["time"] = 232.2595,
["minTime"] = 121.163,
["maxTime"] = 253.86,
["sampleCount"] = 8
},
{
["npcId"] = 71397,
["spellId"] = 145786,
["name"] = "Residue",
["occurrence"] = 5,
["time"] = 232.7475,
["minTime"] = 217.188,
["maxTime"] = 248.307,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 29,
["time"] = 233.265,
["minTime"] = 233.265,
["maxTime"] = 233.265,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 23,
["time"] = 233.317,
["minTime"] = 206.039,
["maxTime"] = 253.517,
["sampleCount"] = 3
},
{
["npcId"] = 72535,
["spellId"] = 145523,
["name"] = "Animated Strike",
["occurrence"] = 36,
["time"] = 233.438,
["minTime"] = 233.438,
["maxTime"] = 233.438,
["sampleCount"] = 1
},
{
["npcId"] = 71385,
["spellId"] = 145712,
["name"] = "Gusting Bomb",
["occurrence"] = 7,
["time"] = 233.988,
["minTime"] = 216.791,
["maxTime"] = 245.699,
["sampleCount"] = 3
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 24,
["time"] = 234.403,
["minTime"] = 234.403,
["maxTime"] = 234.403,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 25,
["time"] = 234.4415,
["minTime"] = 212.991,
["maxTime"] = 255.892,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 142765,
["name"] = "Pulse",
["occurrence"] = 24,
["time"] = 234.477,
["minTime"] = 204.773,
["maxTime"] = 244.141,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 19,
["time"] = 235.0095,
["minTime"] = 128.159,
["maxTime"] = 255.053,
["sampleCount"] = 6
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 22,
["time"] = 235.643,
["minTime"] = 208.314,
["maxTime"] = 255.592,
["sampleCount"] = 3
},
{
["npcId"] = 71405,
["spellId"] = 145286,
["name"] = "Windstorm",
["occurrence"] = 25,
["time"] = 235.646,
["minTime"] = 235.646,
["maxTime"] = 235.646,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 18,
["time"] = 236.0975,
["minTime"] = 125.285,
["maxTime"] = 257.012,
["sampleCount"] = 8
},
{
["npcId"] = 71397,
["spellId"] = 145786,
["name"] = "Residue",
["occurrence"] = 6,
["time"] = 236.602,
["minTime"] = 236.602,
["maxTime"] = 236.602,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 28,
["time"] = 237.559,
["minTime"] = 237.559,
["maxTime"] = 237.559,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 23,
["time"] = 237.66,
["minTime"] = 209.519,
["maxTime"] = 257.231,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 19,
["time"] = 237.794,
["minTime"] = 131.37,
["maxTime"] = 240.851,
["sampleCount"] = 5
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 25,
["time"] = 237.82,
["minTime"] = 216.381,
["maxTime"] = 259.259,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 24,
["time"] = 238.234,
["minTime"] = 211.235,
["maxTime"] = 253.842,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 26,
["time"] = 238.8645,
["minTime"] = 218.919,
["maxTime"] = 258.81,
["sampleCount"] = 2
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 28,
["time"] = 240.686,
["minTime"] = 240.686,
["maxTime"] = 240.686,
["sampleCount"] = 1
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 24,
["time"] = 242.492,
["minTime"] = 215.183,
["maxTime"] = 257.625,
["sampleCount"] = 3
},
{
["npcId"] = 71433,
["spellId"] = 149277,
["name"] = "Nova",
["occurrence"] = 29,
["time"] = 244.18,
["minTime"] = 244.18,
["maxTime"] = 244.18,
["sampleCount"] = 1
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 42,
["time"] = 246.8435,
["minTime"] = 209.996,
["maxTime"] = 255.709,
["sampleCount"] = 4
},
{
["npcId"] = 71433,
["spellId"] = 142775,
["name"] = "Nova",
["occurrence"] = 29,
["time"] = 247.948,
["minTime"] = 247.948,
["maxTime"] = 247.948,
["sampleCount"] = 1
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 48,
["time"] = 250.331,
["minTime"] = 245.328,
["maxTime"] = 255.334,
["sampleCount"] = 2
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 45,
["time"] = 251.61,
["minTime"] = 245.324,
["maxTime"] = 255.331,
["sampleCount"] = 3
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 49,
["time"] = 251.941,
["minTime"] = 246.931,
["maxTime"] = 256.951,
["sampleCount"] = 2
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 50,
["time"] = 251.942,
["minTime"] = 246.932,
["maxTime"] = 256.952,
["sampleCount"] = 2
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 46,
["time"] = 252.011,
["minTime"] = 245.325,
["maxTime"] = 255.332,
["sampleCount"] = 3
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 47,
["time"] = 252.012,
["minTime"] = 245.327,
["maxTime"] = 255.333,
["sampleCount"] = 3
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 43,
["time"] = 252.054,
["minTime"] = 243.711,
["maxTime"] = 257.331,
["sampleCount"] = 4
},
{
["npcId"] = 73660,
["spellId"] = 145937,
["name"] = "Skullspitter's Rage",
["occurrence"] = 44,
["time"] = 252.055,
["minTime"] = 245.322,
["maxTime"] = 257.332,
["sampleCount"] = 4
}
}
}
},
["collectionFingerprint"] = "5b4e4e97413b707505e0f35a3fc3731e7a1e6b72ff048b94f270924acaaa7d67",
["hotfix"] = {

}
} end
