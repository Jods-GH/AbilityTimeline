-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3180] = private.BossTimings[3180] or {}
private.BossTimings[3180]["mythic"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 3,
["captureDigest"] = "bf3bba958a158217a6559e20063b08ca61bc6bc6f8f89b9bd4bfae6557bfdb57",
["stages"] = {
[1] = {
["duration"] = 280.187,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 240431,
["spellId"] = 1258659,
["name"] = "Light Infused",
["occurrence"] = 1,
["time"] = 0.04,
["minTime"] = 0.005,
["maxTime"] = 0.099,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1272380,
["name"] = "Zealous Spirit",
["occurrence"] = 1,
["time"] = 3.979,
["minTime"] = 3.923,
["maxTime"] = 4.014,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 1,
["time"] = 8.031,
["minTime"] = 7.975,
["maxTime"] = 27.628,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1276639,
["name"] = "Searing Radiance",
["occurrence"] = 1,
["time"] = 10.53,
["minTime"] = 10.464,
["maxTime"] = 10.576,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 1,
["time"] = 10.567,
["minTime"] = 10.489,
["maxTime"] = 10.632,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 2,
["time"] = 10.582,
["minTime"] = 10.532,
["maxTime"] = 62.684,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 3,
["time"] = 10.616,
["minTime"] = 10.534,
["maxTime"] = 114.899,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 4,
["time"] = 11.74,
["minTime"] = 10.572,
["maxTime"] = 114.954,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 1,
["time"] = 14.98,
["minTime"] = 14.933,
["maxTime"] = 15.012,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 1,
["time"] = 16.739,
["minTime"] = 16.695,
["maxTime"] = 16.779,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 1,
["time"] = 21.988,
["minTime"] = 21.938,
["maxTime"] = 22.029,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1258662,
["name"] = "Light Infused",
["occurrence"] = 1,
["time"] = 25.978,
["minTime"] = 25.913,
["maxTime"] = 26.038,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 2,
["time"] = 27.599,
["minTime"] = 27.497,
["maxTime"] = 30.129,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246162,
["name"] = "Aura of Devotion",
["occurrence"] = 1,
["time"] = 28.978,
["minTime"] = 28.914,
["maxTime"] = 29.024,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 1,
["time"] = 28.998,
["minTime"] = 28.954,
["maxTime"] = 35.115,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 3,
["time"] = 30.064,
["minTime"] = 29.991,
["maxTime"] = 47.657,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1248674,
["name"] = "Sacred Shield",
["occurrence"] = 1,
["time"] = 32.578,
["minTime"] = 32.502,
["maxTime"] = 32.636,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1249130,
["name"] = "Elekk Charge",
["occurrence"] = 1,
["time"] = 32.588,
["minTime"] = 32.502,
["maxTime"] = 32.639,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 2,
["time"] = 32.979,
["minTime"] = 32.934,
["maxTime"] = 33.018,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1248644,
["name"] = "Divine Toll",
["occurrence"] = 1,
["time"] = 34.019,
["minTime"] = 33.94,
["maxTime"] = 34.079,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 2,
["time"] = 39.983,
["minTime"] = 39.907,
["maxTime"] = 40.044,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 4,
["time"] = 47.612,
["minTime"] = 47.53,
["maxTime"] = 50.163,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 5,
["time"] = 50.138,
["minTime"] = 50.03,
["maxTime"] = 52.71,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 3,
["time"] = 50.971,
["minTime"] = 50.925,
["maxTime"] = 51.009,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 6,
["time"] = 52.654,
["minTime"] = 52.572,
["maxTime"] = 55.222,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 7,
["time"] = 55.17,
["minTime"] = 55.096,
["maxTime"] = 57.739,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1272423,
["name"] = "Zealous Spirit",
["occurrence"] = 1,
["time"] = 56.975,
["minTime"] = 56.921,
["maxTime"] = 57.023,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 8,
["time"] = 57.689,
["minTime"] = 57.596,
["maxTime"] = 60.255,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 3,
["time"] = 57.987,
["minTime"] = 57.91,
["maxTime"] = 58.022,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 9,
["time"] = 60.214,
["minTime"] = 60.109,
["maxTime"] = 84.806,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1251857,
["name"] = "Judgment",
["occurrence"] = 1,
["time"] = 60.987,
["minTime"] = 60.922,
["maxTime"] = 61.028,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1251859,
["name"] = "Shield of the Righteous",
["occurrence"] = 1,
["time"] = 62.246,
["minTime"] = 62.199,
["maxTime"] = 62.28,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255738,
["name"] = "Searing Radiance",
["occurrence"] = 1,
["time"] = 62.701,
["minTime"] = 62.638,
["maxTime"] = 62.761,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 5,
["time"] = 62.725,
["minTime"] = 10.6,
["maxTime"] = 115.556,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 6,
["time"] = 62.767,
["minTime"] = 10.728,
["maxTime"] = 184.482,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 7,
["time"] = 62.8375,
["minTime"] = 11.828,
["maxTime"] = 182.131,
["sampleCount"] = 24
},
{
["npcId"] = 240437,
["spellId"] = 1246736,
["name"] = "Judgment",
["occurrence"] = 1,
["time"] = 64.98,
["minTime"] = 64.935,
["maxTime"] = 65.01,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1251812,
["name"] = "Final Verdict",
["occurrence"] = 1,
["time"] = 66.247,
["minTime"] = 66.185,
["maxTime"] = 66.284,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 4,
["time"] = 68.982,
["minTime"] = 68.915,
["maxTime"] = 69.01,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 2,
["time"] = 70.741,
["minTime"] = 70.67,
["maxTime"] = 70.771,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 4,
["time"] = 75.99,
["minTime"] = 75.911,
["maxTime"] = 76.019,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1258662,
["name"] = "Light Infused",
["occurrence"] = 2,
["time"] = 78.984,
["minTime"] = 78.921,
["maxTime"] = 79.022,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 10,
["time"] = 79.818,
["minTime"] = 79.658,
["maxTime"] = 87.321,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1248449,
["name"] = "Aura of Wrath",
["occurrence"] = 1,
["time"] = 81.986,
["minTime"] = 81.934,
["maxTime"] = 82.025,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 1,
["time"] = 82.0345,
["minTime"] = 81.962,
["maxTime"] = 241.011,
["sampleCount"] = 22
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 2,
["time"] = 83.042,
["minTime"] = 82.028,
["maxTime"] = 241.016,
["sampleCount"] = 11
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 11,
["time"] = 84.666,
["minTime"] = 82.173,
["maxTime"] = 89.867,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 3,
["time"] = 85.459,
["minTime"] = 82.091,
["maxTime"] = 244.348,
["sampleCount"] = 8
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 12,
["time"] = 87.176,
["minTime"] = 84.696,
["maxTime"] = 107.393,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 8,
["time"] = 89.438,
["minTime"] = 12.323,
["maxTime"] = 234.156,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 13,
["time"] = 89.749,
["minTime"] = 87.231,
["maxTime"] = 109.916,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 9,
["time"] = 89.789,
["minTime"] = 13.074,
["maxTime"] = 234.175,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1248674,
["name"] = "Sacred Shield",
["occurrence"] = 2,
["time"] = 92.309,
["minTime"] = 92.218,
["maxTime"] = 92.41,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1249130,
["name"] = "Elekk Charge",
["occurrence"] = 2,
["time"] = 92.32,
["minTime"] = 92.227,
["maxTime"] = 92.411,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 3,
["time"] = 94.744,
["minTime"] = 94.68,
["maxTime"] = 94.788,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 4,
["time"] = 106.74,
["minTime"] = 106.685,
["maxTime"] = 106.779,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 14,
["time"] = 107.27,
["minTime"] = 89.755,
["maxTime"] = 112.442,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 15,
["time"] = 109.796,
["minTime"] = 107.291,
["maxTime"] = 182.708,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1272425,
["name"] = "Zealous Spirit",
["occurrence"] = 1,
["time"] = 111.983,
["minTime"] = 109.952,
["maxTime"] = 112.064,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 5,
["time"] = 111.991,
["minTime"] = 111.939,
["maxTime"] = 112.028,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 16,
["time"] = 112.33,
["minTime"] = 109.816,
["maxTime"] = 201.725,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255738,
["name"] = "Searing Radiance",
["occurrence"] = 2,
["time"] = 114.881,
["minTime"] = 114.801,
["maxTime"] = 114.995,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 11,
["time"] = 114.937,
["minTime"] = 14.596,
["maxTime"] = 234.254,
["sampleCount"] = 23
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 12,
["time"] = 114.95,
["minTime"] = 16.307,
["maxTime"] = 234.224,
["sampleCount"] = 21
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 13,
["time"] = 114.951,
["minTime"] = 17.626,
["maxTime"] = 247.204,
["sampleCount"] = 19
},
{
["npcId"] = 240431,
["spellId"] = 1251857,
["name"] = "Judgment",
["occurrence"] = 2,
["time"] = 114.991,
["minTime"] = 114.929,
["maxTime"] = 115.034,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 14,
["time"] = 115.4355,
["minTime"] = 62.67,
["maxTime"] = 247.855,
["sampleCount"] = 18
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 15,
["time"] = 116.012,
["minTime"] = 62.715,
["maxTime"] = 248.732,
["sampleCount"] = 17
},
{
["npcId"] = 240431,
["spellId"] = 1251859,
["name"] = "Shield of the Righteous",
["occurrence"] = 2,
["time"] = 116.25,
["minTime"] = 116.202,
["maxTime"] = 116.283,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 16,
["time"] = 116.706,
["minTime"] = 62.76,
["maxTime"] = 234.306,
["sampleCount"] = 15
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 10,
["time"] = 117.0015,
["minTime"] = 14.024,
["maxTime"] = 234.201,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 17,
["time"] = 117.477,
["minTime"] = 62.761,
["maxTime"] = 234.155,
["sampleCount"] = 13
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 18,
["time"] = 118.975,
["minTime"] = 62.79,
["maxTime"] = 234.18,
["sampleCount"] = 13
},
{
["npcId"] = 240437,
["spellId"] = 1246736,
["name"] = "Judgment",
["occurrence"] = 2,
["time"] = 118.986,
["minTime"] = 118.944,
["maxTime"] = 119.047,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1251812,
["name"] = "Final Verdict",
["occurrence"] = 2,
["time"] = 120.249,
["minTime"] = 120.207,
["maxTime"] = 120.293,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1272310,
["name"] = "Divine Storm",
["occurrence"] = 1,
["time"] = 122.978,
["minTime"] = 122.935,
["maxTime"] = 123.02,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 5,
["time"] = 124.733,
["minTime"] = 124.685,
["maxTime"] = 124.802,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 6,
["time"] = 129.987,
["minTime"] = 129.923,
["maxTime"] = 130.034,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1276982,
["name"] = "Divine Consecration",
["occurrence"] = 1,
["time"] = 131.117,
["minTime"] = 130.336,
["maxTime"] = 131.898,
["sampleCount"] = 2
},
{
["npcId"] = 240431,
["spellId"] = 1258662,
["name"] = "Light Infused",
["occurrence"] = 3,
["time"] = 132.418,
["minTime"] = 132.321,
["maxTime"] = 132.553,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1248451,
["name"] = "Aura of Peace",
["occurrence"] = 1,
["time"] = 137.428,
["minTime"] = 137.312,
["maxTime"] = 137.544,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1248452,
["name"] = "Aura of Peace",
["occurrence"] = 1,
["time"] = 137.43,
["minTime"] = 137.312,
["maxTime"] = 137.558,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1248452,
["name"] = "Aura of Peace",
["occurrence"] = 2,
["time"] = 137.454,
["minTime"] = 137.322,
["maxTime"] = 143.538,
["sampleCount"] = 22
},
{
["npcId"] = 240438,
["spellId"] = 1248452,
["name"] = "Aura of Peace",
["occurrence"] = 3,
["time"] = 137.494,
["minTime"] = 137.4,
["maxTime"] = 137.574,
["sampleCount"] = 11
},
{
["npcId"] = 240438,
["spellId"] = 1248452,
["name"] = "Aura of Peace",
["occurrence"] = 4,
["time"] = 137.546,
["minTime"] = 137.463,
["maxTime"] = 137.575,
["sampleCount"] = 4
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 6,
["time"] = 138.74,
["minTime"] = 138.686,
["maxTime"] = 138.774,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1248452,
["name"] = "Aura of Peace",
["occurrence"] = 5,
["time"] = 140.459,
["minTime"] = 137.525,
["maxTime"] = 143.393,
["sampleCount"] = 2
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 5,
["time"] = 140.973,
["minTime"] = 140.926,
["maxTime"] = 141.013,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1248710,
["name"] = "Tyr's Wrath",
["occurrence"] = 1,
["time"] = 142.535,
["minTime"] = 142.423,
["maxTime"] = 142.641,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 7,
["time"] = 144.74,
["minTime"] = 144.695,
["maxTime"] = 144.764,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1251857,
["name"] = "Judgment",
["occurrence"] = 3,
["time"] = 150.991,
["minTime"] = 150.94,
["maxTime"] = 151.03,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1251859,
["name"] = "Shield of the Righteous",
["occurrence"] = 3,
["time"] = 152.241,
["minTime"] = 152.18,
["maxTime"] = 152.291,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246736,
["name"] = "Judgment",
["occurrence"] = 3,
["time"] = 154.991,
["minTime"] = 154.908,
["maxTime"] = 155.034,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1251812,
["name"] = "Final Verdict",
["occurrence"] = 3,
["time"] = 156.247,
["minTime"] = 156.176,
["maxTime"] = 156.288,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1276982,
["name"] = "Divine Consecration",
["occurrence"] = 1,
["time"] = 156.884,
["minTime"] = 74.991,
["maxTime"] = 261.933,
["sampleCount"] = 4
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 6,
["time"] = 158.981,
["minTime"] = 158.929,
["maxTime"] = 159.071,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 34,
["time"] = 159.694,
["minTime"] = 120.003,
["maxTime"] = 248.405,
["sampleCount"] = 4
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 35,
["time"] = 160.3845,
["minTime"] = 120.508,
["maxTime"] = 249.126,
["sampleCount"] = 4
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 8,
["time"] = 160.732,
["minTime"] = 160.674,
["maxTime"] = 160.779,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1248674,
["name"] = "Sacred Shield",
["occurrence"] = 3,
["time"] = 164.582,
["minTime"] = 164.474,
["maxTime"] = 164.697,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1249130,
["name"] = "Elekk Charge",
["occurrence"] = 3,
["time"] = 164.582,
["minTime"] = 164.474,
["maxTime"] = 164.697,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1272380,
["name"] = "Zealous Spirit",
["occurrence"] = 2,
["time"] = 164.618,
["minTime"] = 164.497,
["maxTime"] = 164.73,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 7,
["time"] = 165.974,
["minTime"] = 165.951,
["maxTime"] = 166.038,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1251857,
["name"] = "Judgment",
["occurrence"] = 4,
["time"] = 168.985,
["minTime"] = 168.942,
["maxTime"] = 169.032,
["sampleCount"] = 25
},
{
["npcId"] = 240431,
["spellId"] = 1251859,
["name"] = "Shield of the Righteous",
["occurrence"] = 4,
["time"] = 170.241,
["minTime"] = 170.193,
["maxTime"] = 170.288,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246736,
["name"] = "Judgment",
["occurrence"] = 4,
["time"] = 172.994,
["minTime"] = 172.947,
["maxTime"] = 227.023,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1251812,
["name"] = "Final Verdict",
["occurrence"] = 4,
["time"] = 174.248,
["minTime"] = 174.205,
["maxTime"] = 228.292,
["sampleCount"] = 25
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 7,
["time"] = 176.9805,
["minTime"] = 176.9,
["maxTime"] = 177.015,
["sampleCount"] = 24
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 9,
["time"] = 178.7405,
["minTime"] = 178.673,
["maxTime"] = 178.777,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 17,
["time"] = 179.383,
["minTime"] = 112.329,
["maxTime"] = 204.051,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 18,
["time"] = 181.928,
["minTime"] = 179.408,
["maxTime"] = 206.575,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 19,
["time"] = 182.074,
["minTime"] = 65.27,
["maxTime"] = 234.827,
["sampleCount"] = 13
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 20,
["time"] = 182.936,
["minTime"] = 66.025,
["maxTime"] = 234.226,
["sampleCount"] = 12
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 22,
["time"] = 183.5915,
["minTime"] = 68.105,
["maxTime"] = 234.341,
["sampleCount"] = 10
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 23,
["time"] = 183.903,
["minTime"] = 68.704,
["maxTime"] = 234.943,
["sampleCount"] = 10
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 8,
["time"] = 183.986,
["minTime"] = 183.908,
["maxTime"] = 184.035,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 21,
["time"] = 184.4,
["minTime"] = 67.167,
["maxTime"] = 234.839,
["sampleCount"] = 11
},
{
["npcId"] = 240438,
["spellId"] = 1276639,
["name"] = "Searing Radiance",
["occurrence"] = 2,
["time"] = 184.408,
["minTime"] = 181.967,
["maxTime"] = 184.719,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 36,
["time"] = 184.479,
["minTime"] = 128.33,
["maxTime"] = 234.197,
["sampleCount"] = 3
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 37,
["time"] = 184.48,
["minTime"] = 129.237,
["maxTime"] = 234.216,
["sampleCount"] = 3
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 38,
["time"] = 184.542,
["minTime"] = 184.46,
["maxTime"] = 234.242,
["sampleCount"] = 3
},
{
["npcId"] = 240431,
["spellId"] = 1258662,
["name"] = "Light Infused",
["occurrence"] = 4,
["time"] = 184.984,
["minTime"] = 184.932,
["maxTime"] = 185.019,
["sampleCount"] = 23
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 24,
["time"] = 186.195,
["minTime"] = 114.88,
["maxTime"] = 235.714,
["sampleCount"] = 9
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 3,
["time"] = 187.975,
["minTime"] = 28.995,
["maxTime"] = 195.107,
["sampleCount"] = 20
},
{
["npcId"] = 240431,
["spellId"] = 1246162,
["name"] = "Aura of Devotion",
["occurrence"] = 2,
["time"] = 187.986,
["minTime"] = 187.948,
["maxTime"] = 188.043,
["sampleCount"] = 23
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 2,
["time"] = 187.988,
["minTime"] = 28.955,
["maxTime"] = 193.487,
["sampleCount"] = 25
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 33,
["time"] = 191.957,
["minTime"] = 119.277,
["maxTime"] = 247.71,
["sampleCount"] = 5
},
{
["npcId"] = 240431,
["spellId"] = 1248644,
["name"] = "Divine Toll",
["occurrence"] = 2,
["time"] = 193.0175,
["minTime"] = 192.97,
["maxTime"] = 193.069,
["sampleCount"] = 22
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 4,
["time"] = 193.753,
["minTime"] = 36.076,
["maxTime"] = 200.312,
["sampleCount"] = 16
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 5,
["time"] = 194.0495,
["minTime"] = 37.714,
["maxTime"] = 205.598,
["sampleCount"] = 14
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 8,
["time"] = 194.9845,
["minTime"] = 194.918,
["maxTime"] = 195.017,
["sampleCount"] = 24
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 6,
["time"] = 195.729,
["minTime"] = 39.409,
["maxTime"] = 210.827,
["sampleCount"] = 13
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 7,
["time"] = 196.15,
["minTime"] = 41.26,
["maxTime"] = 204.483,
["sampleCount"] = 12
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 9,
["time"] = 196.155,
["minTime"] = 44.52,
["maxTime"] = 202.778,
["sampleCount"] = 11
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 8,
["time"] = 196.2105,
["minTime"] = 41.684,
["maxTime"] = 209.74,
["sampleCount"] = 12
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 10,
["time"] = 196.872,
["minTime"] = 48.672,
["maxTime"] = 207.633,
["sampleCount"] = 11
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 29,
["time"] = 198.877,
["minTime"] = 198.877,
["maxTime"] = 198.877,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 30,
["time"] = 198.925,
["minTime"] = 198.925,
["maxTime"] = 198.925,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 31,
["time"] = 199.963,
["minTime"] = 199.963,
["maxTime"] = 199.963,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 32,
["time"] = 200.078,
["minTime"] = 200.078,
["maxTime"] = 200.078,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 33,
["time"] = 200.135,
["minTime"] = 200.135,
["maxTime"] = 200.135,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 34,
["time"] = 200.5,
["minTime"] = 200.5,
["maxTime"] = 200.5,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 14,
["time"] = 200.599,
["minTime"] = 53.477,
["maxTime"] = 211.878,
["sampleCount"] = 7
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 11,
["time"] = 200.7375,
["minTime"] = 49.443,
["maxTime"] = 210.067,
["sampleCount"] = 10
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 13,
["time"] = 201.213,
["minTime"] = 51.834,
["maxTime"] = 208.578,
["sampleCount"] = 8
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 19,
["time"] = 201.4995,
["minTime"] = 181.923,
["maxTime"] = 224.1,
["sampleCount"] = 24
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 12,
["time"] = 201.533,
["minTime"] = 50.624,
["maxTime"] = 212.881,
["sampleCount"] = 10
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 15,
["time"] = 201.6435,
["minTime"] = 193.014,
["maxTime"] = 209.116,
["sampleCount"] = 6
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 9,
["time"] = 201.995,
["minTime"] = 201.944,
["maxTime"] = 202.1,
["sampleCount"] = 23
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 16,
["time"] = 202.4905,
["minTime"] = 195.626,
["maxTime"] = 210.903,
["sampleCount"] = 6
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 24,
["time"] = 203.5705,
["minTime"] = 197.621,
["maxTime"] = 209.52,
["sampleCount"] = 2
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 20,
["time"] = 204.0175,
["minTime"] = 201.481,
["maxTime"] = 226.606,
["sampleCount"] = 24
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 25,
["time"] = 204.0505,
["minTime"] = 197.767,
["maxTime"] = 210.334,
["sampleCount"] = 2
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 35,
["time"] = 204.553,
["minTime"] = 204.553,
["maxTime"] = 204.553,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 26,
["time"] = 204.5995,
["minTime"] = 198.072,
["maxTime"] = 211.127,
["sampleCount"] = 2
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 17,
["time"] = 204.841,
["minTime"] = 196.308,
["maxTime"] = 212.084,
["sampleCount"] = 6
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 27,
["time"] = 205.075,
["minTime"] = 198.09,
["maxTime"] = 212.06,
["sampleCount"] = 2
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 28,
["time"] = 205.4095,
["minTime"] = 198.238,
["maxTime"] = 212.581,
["sampleCount"] = 2
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 18,
["time"] = 206.452,
["minTime"] = 196.458,
["maxTime"] = 212.66,
["sampleCount"] = 5
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 21,
["time"] = 206.511,
["minTime"] = 203.986,
["maxTime"] = 229.088,
["sampleCount"] = 23
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 20,
["time"] = 207.149,
["minTime"] = 196.522,
["maxTime"] = 208.644,
["sampleCount"] = 3
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 21,
["time"] = 207.155,
["minTime"] = 196.566,
["maxTime"] = 209.111,
["sampleCount"] = 3
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 19,
["time"] = 207.556,
["minTime"] = 196.459,
["maxTime"] = 211.511,
["sampleCount"] = 4
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 22,
["time"] = 208.081,
["minTime"] = 196.617,
["maxTime"] = 209.174,
["sampleCount"] = 3
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 36,
["time"] = 208.566,
["minTime"] = 208.566,
["maxTime"] = 208.566,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1246165,
["name"] = "Aura of Devotion",
["occurrence"] = 23,
["time"] = 208.878,
["minTime"] = 196.947,
["maxTime"] = 210.445,
["sampleCount"] = 3
},
{
["npcId"] = 240438,
["spellId"] = 1248674,
["name"] = "Sacred Shield",
["occurrence"] = 4,
["time"] = 209.072,
["minTime"] = 208.988,
["maxTime"] = 211.516,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1249130,
["name"] = "Elekk Charge",
["occurrence"] = 4,
["time"] = 209.0835,
["minTime"] = 208.988,
["maxTime"] = 211.517,
["sampleCount"] = 24
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 28,
["time"] = 211.567,
["minTime"] = 116.025,
["maxTime"] = 238.544,
["sampleCount"] = 8
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 32,
["time"] = 212.8225,
["minTime"] = 118.654,
["maxTime"] = 247.156,
["sampleCount"] = 6
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 9,
["time"] = 212.98,
["minTime"] = 212.951,
["maxTime"] = 213.031,
["sampleCount"] = 21
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 29,
["time"] = 212.994,
["minTime"] = 116.94,
["maxTime"] = 247.486,
["sampleCount"] = 8
},
{
["npcId"] = 240431,
["spellId"] = 1272423,
["name"] = "Zealous Spirit",
["occurrence"] = 2,
["time"] = 215.981,
["minTime"] = 215.929,
["maxTime"] = 216.013,
["sampleCount"] = 22
},
{
["npcId"] = 240438,
["spellId"] = 1278108,
["name"] = "Retribution",
["occurrence"] = 2,
["time"] = 216.7655,
["minTime"] = 175.546,
["maxTime"] = 267.09,
["sampleCount"] = 4
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 10,
["time"] = 219.983,
["minTime"] = 219.937,
["maxTime"] = 220.023,
["sampleCount"] = 19
},
{
["npcId"] = 240431,
["spellId"] = 1251857,
["name"] = "Judgment",
["occurrence"] = 5,
["time"] = 222.983,
["minTime"] = 222.928,
["maxTime"] = 223.022,
["sampleCount"] = 22
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 22,
["time"] = 224.0675,
["minTime"] = 206.505,
["maxTime"] = 231.625,
["sampleCount"] = 22
},
{
["npcId"] = 240431,
["spellId"] = 1251859,
["name"] = "Shield of the Righteous",
["occurrence"] = 5,
["time"] = 224.2455,
["minTime"] = 224.21,
["maxTime"] = 224.304,
["sampleCount"] = 22
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 23,
["time"] = 226.5765,
["minTime"] = 224.05,
["maxTime"] = 251.142,
["sampleCount"] = 22
},
{
["npcId"] = 240437,
["spellId"] = 1246736,
["name"] = "Judgment",
["occurrence"] = 5,
["time"] = 226.98,
["minTime"] = 226.938,
["maxTime"] = 227.011,
["sampleCount"] = 16
},
{
["npcId"] = 240437,
["spellId"] = 1251812,
["name"] = "Final Verdict",
["occurrence"] = 5,
["time"] = 228.2475,
["minTime"] = 228.193,
["maxTime"] = 228.265,
["sampleCount"] = 16
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 24,
["time"] = 229.101,
["minTime"] = 226.555,
["maxTime"] = 253.657,
["sampleCount"] = 22
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 10,
["time"] = 230.98,
["minTime"] = 230.945,
["maxTime"] = 231.015,
["sampleCount"] = 16
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 25,
["time"] = 231.64,
["minTime"] = 229.074,
["maxTime"] = 256.174,
["sampleCount"] = 21
},
{
["npcId"] = 240438,
["spellId"] = 1278108,
["name"] = "Retribution",
["occurrence"] = 1,
["time"] = 231.781,
["minTime"] = 174.332,
["maxTime"] = 272.882,
["sampleCount"] = 20
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 10,
["time"] = 232.7385,
["minTime"] = 232.708,
["maxTime"] = 232.801,
["sampleCount"] = 22
},
{
["npcId"] = 240438,
["spellId"] = 1255738,
["name"] = "Searing Radiance",
["occurrence"] = 3,
["time"] = 234.144,
["minTime"] = 234.064,
["maxTime"] = 234.213,
["sampleCount"] = 21
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 25,
["time"] = 234.168,
["minTime"] = 114.881,
["maxTime"] = 236.282,
["sampleCount"] = 9
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 26,
["time"] = 234.17,
["minTime"] = 114.924,
["maxTime"] = 237.158,
["sampleCount"] = 9
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 27,
["time"] = 234.209,
["minTime"] = 115.437,
["maxTime"] = 238.031,
["sampleCount"] = 9
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 39,
["time"] = 234.215,
["minTime"] = 184.494,
["maxTime"] = 234.254,
["sampleCount"] = 3
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 40,
["time"] = 234.243,
["minTime"] = 184.51,
["maxTime"] = 234.288,
["sampleCount"] = 3
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 41,
["time"] = 234.4375,
["minTime"] = 234.105,
["maxTime"] = 234.77,
["sampleCount"] = 2
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 42,
["time"] = 234.6805,
["minTime"] = 234.139,
["maxTime"] = 235.222,
["sampleCount"] = 2
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 43,
["time"] = 234.7195,
["minTime"] = 234.14,
["maxTime"] = 235.299,
["sampleCount"] = 2
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 30,
["time"] = 235.659,
["minTime"] = 117.298,
["maxTime"] = 248.07,
["sampleCount"] = 8
},
{
["npcId"] = 240438,
["spellId"] = 1255739,
["name"] = "Searing Radiance",
["occurrence"] = 31,
["time"] = 236.005,
["minTime"] = 118.044,
["maxTime"] = 249.043,
["sampleCount"] = 8
},
{
["npcId"] = 240431,
["spellId"] = 1278108,
["name"] = "Retribution",
["occurrence"] = 1,
["time"] = 236.8615,
["minTime"] = 201.246,
["maxTime"] = 272.882,
["sampleCount"] = 22
},
{
["npcId"] = 240431,
["spellId"] = 1258662,
["name"] = "Light Infused",
["occurrence"] = 5,
["time"] = 237.981,
["minTime"] = 237.959,
["maxTime"] = 238.005,
["sampleCount"] = 10
},
{
["npcId"] = 240437,
["spellId"] = 1248449,
["name"] = "Aura of Wrath",
["occurrence"] = 2,
["time"] = 240.984,
["minTime"] = 240.946,
["maxTime"] = 241.024,
["sampleCount"] = 9
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 6,
["time"] = 241.094,
["minTime"] = 240.988,
["maxTime"] = 249.763,
["sampleCount"] = 3
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 7,
["time"] = 244.172,
["minTime"] = 242.096,
["maxTime"] = 255.019,
["sampleCount"] = 3
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 5,
["time"] = 244.2,
["minTime"] = 94.725,
["maxTime"] = 248.07,
["sampleCount"] = 4
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 4,
["time"] = 244.501,
["minTime"] = 85.333,
["maxTime"] = 247.34,
["sampleCount"] = 5
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 9,
["time"] = 248.073,
["minTime"] = 248.073,
["maxTime"] = 248.073,
["sampleCount"] = 1
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 26,
["time"] = 251.206,
["minTime"] = 231.611,
["maxTime"] = 258.687,
["sampleCount"] = 17
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 27,
["time"] = 253.709,
["minTime"] = 251.162,
["maxTime"] = 258.755,
["sampleCount"] = 14
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 11,
["time"] = 253.7295,
["minTime"] = 253.683,
["maxTime"] = 253.779,
["sampleCount"] = 20
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 10,
["time"] = 253.812,
["minTime"] = 253.812,
["maxTime"] = 253.812,
["sampleCount"] = 1
},
{
["npcId"] = 240437,
["spellId"] = 1248450,
["name"] = "Aura of Wrath",
["occurrence"] = 8,
["time"] = 255.584,
["minTime"] = 245.102,
["maxTime"] = 255.597,
["sampleCount"] = 3
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 28,
["time"] = 256.221,
["minTime"] = 253.676,
["maxTime"] = 276.208,
["sampleCount"] = 12
},
{
["npcId"] = 240437,
["spellId"] = 1278108,
["name"] = "Retribution",
["occurrence"] = 1,
["time"] = 258.3665,
["minTime"] = 174.332,
["maxTime"] = 271.536,
["sampleCount"] = 8
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 29,
["time"] = 258.661,
["minTime"] = 256.201,
["maxTime"] = 258.767,
["sampleCount"] = 7
},
{
["npcId"] = 240438,
["spellId"] = 1246745,
["name"] = "Exorcism",
["occurrence"] = 30,
["time"] = 258.7275,
["minTime"] = 258.714,
["maxTime"] = 258.741,
["sampleCount"] = 2
},
{
["npcId"] = 240431,
["spellId"] = 1278108,
["name"] = "Retribution",
["occurrence"] = 2,
["time"] = 260.4295,
["minTime"] = 223.221,
["maxTime"] = 276.406,
["sampleCount"] = 20
},
{
["npcId"] = 240438,
["spellId"] = 1248674,
["name"] = "Sacred Shield",
["occurrence"] = 5,
["time"] = 261.227,
["minTime"] = 261.124,
["maxTime"] = 261.287,
["sampleCount"] = 8
},
{
["npcId"] = 240438,
["spellId"] = 1249130,
["name"] = "Elekk Charge",
["occurrence"] = 5,
["time"] = 261.251,
["minTime"] = 261.139,
["maxTime"] = 261.292,
["sampleCount"] = 8
},
{
["npcId"] = 240437,
["spellId"] = 1246765,
["name"] = "Divine Storm",
["occurrence"] = 11,
["time"] = 266.9725,
["minTime"] = 266.937,
["maxTime"] = 266.994,
["sampleCount"] = 6
},
{
["npcId"] = 240431,
["spellId"] = 1246497,
["name"] = "Avenger's Shield",
["occurrence"] = 12,
["time"] = 268.738,
["minTime"] = 268.706,
["maxTime"] = 268.769,
["sampleCount"] = 14
},
{
["npcId"] = 240437,
["spellId"] = 1272425,
["name"] = "Zealous Spirit",
["occurrence"] = 2,
["time"] = 268.969,
["minTime"] = 268.946,
["maxTime"] = 268.987,
["sampleCount"] = 5
},
{
["npcId"] = 240437,
["spellId"] = 1278108,
["name"] = "Retribution",
["occurrence"] = 2,
["time"] = 273.349,
["minTime"] = 273.349,
["maxTime"] = 273.349,
["sampleCount"] = 1
},
{
["npcId"] = 240437,
["spellId"] = 1246749,
["name"] = "Sacred Toll",
["occurrence"] = 11,
["time"] = 273.97,
["minTime"] = 273.97,
["maxTime"] = 273.97,
["sampleCount"] = 1
},
{
["npcId"] = 240431,
["spellId"] = 1251857,
["name"] = "Judgment",
["occurrence"] = 6,
["time"] = 276.969,
["minTime"] = 276.946,
["maxTime"] = 276.996,
["sampleCount"] = 4
},
{
["npcId"] = 240431,
["spellId"] = 1251859,
["name"] = "Shield of the Righteous",
["occurrence"] = 6,
["time"] = 278.229,
["minTime"] = 278.213,
["maxTime"] = 278.245,
["sampleCount"] = 2
}
}
}
},
["collectionFingerprint"] = "02a3d1722730afa95ef66c5ca3c706e5d4136252bcb40d8c32989ccbe32c369c",
["hotfix"] = {

}
} end
