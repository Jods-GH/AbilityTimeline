-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3344] = private.BossTimings[3344] or {}
private.BossTimings[3344]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "14a2a972080fa07eba2f1a20a9672c9d5085f0f38866ad03618c8304b46ccc21",
["stages"] = {
[1] = {
["duration"] = 71.285,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 250076,
["spellId"] = 1258277,
["name"] = "Putrid Strike",
["occurrence"] = 1,
["time"] = 8.48,
["minTime"] = 5.81,
["maxTime"] = 10.846,
["medianTime"] = 8.48,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258747,
["name"] = "Mycosis",
["occurrence"] = 1,
["time"] = 11.771,
["minTime"] = 8.239,
["maxTime"] = 14.784,
["medianTime"] = 11.771,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258572,
["name"] = "Rotting Breath",
["occurrence"] = 1,
["time"] = 15.728,
["minTime"] = 15.405,
["maxTime"] = 16.115,
["medianTime"] = 15.728,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258277,
["name"] = "Putrid Strike",
["occurrence"] = 2,
["time"] = 23.268,
["minTime"] = 16.623,
["maxTime"] = 37.217,
["medianTime"] = 23.268,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258747,
["name"] = "Mycosis",
["occurrence"] = 2,
["time"] = 23.268,
["minTime"] = 20.356,
["maxTime"] = 37.363,
["medianTime"] = 23.268,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258572,
["name"] = "Rotting Breath",
["occurrence"] = 2,
["time"] = 35.207,
["minTime"] = 31.381,
["maxTime"] = 37.406,
["medianTime"] = 35.207,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258747,
["name"] = "Mycosis",
["occurrence"] = 3,
["time"] = 37.42,
["minTime"] = 32.625,
["maxTime"] = 51.133,
["medianTime"] = 37.42,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258277,
["name"] = "Putrid Strike",
["occurrence"] = 3,
["time"] = 37.548,
["minTime"] = 32.522,
["maxTime"] = 50.573,
["medianTime"] = 37.548,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258747,
["name"] = "Mycosis",
["occurrence"] = 4,
["time"] = 49.76,
["minTime"] = 43.403,
["maxTime"] = 62.127,
["medianTime"] = 49.76,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258277,
["name"] = "Putrid Strike",
["occurrence"] = 4,
["time"] = 52.332,
["minTime"] = 45.764,
["maxTime"] = 65.088,
["medianTime"] = 52.332,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258572,
["name"] = "Rotting Breath",
["occurrence"] = 3,
["time"] = 53.577,
["minTime"] = 47.528,
["maxTime"] = 58.026,
["medianTime"] = 53.577,
["sampleCount"] = 25
},
{
["npcId"] = 250076,
["spellId"] = 1258747,
["name"] = "Mycosis",
["occurrence"] = 5,
["time"] = 58.9495,
["minTime"] = 54.194,
["maxTime"] = 69.297,
["medianTime"] = 58.9495,
["sampleCount"] = 22
},
{
["npcId"] = 250076,
["spellId"] = 1258277,
["name"] = "Putrid Strike",
["occurrence"] = 5,
["time"] = 61.8885,
["minTime"] = 57.078,
["maxTime"] = 65.541,
["medianTime"] = 61.8885,
["sampleCount"] = 12
},
{
["npcId"] = 250076,
["spellId"] = 1258747,
["name"] = "Mycosis",
["occurrence"] = 6,
["time"] = 67.515,
["minTime"] = 64.088,
["maxTime"] = 69.448,
["medianTime"] = 67.515,
["sampleCount"] = 3
},
{
["npcId"] = 250076,
["spellId"] = 1258572,
["name"] = "Rotting Breath",
["occurrence"] = 4,
["time"] = 69.448,
["minTime"] = 65.901,
["maxTime"] = 70.684,
["medianTime"] = 69.448,
["sampleCount"] = 5
}
}
}
},
["collectionFingerprint"] = "2e5e4c9a080cd9973cc92a795cdefe19338bbc360b69c8587433ef7dce925280",
["hotfix"] = {
["date"] = 1797465600,
["digest"] = "19b23a9fe5c4fabdeb105a0c526343e02ac5419bfd6a3780d89172d83f1db4f7",
["notes"] = {
"anara chillwind anara chillwind will now reset when leaving her encounter space.",
"elder minderel healing ala'ro will now begin the encounter.",
"nythus reverted yesterday's change to crushing brambles damage. developers' notes: this hotfix did not work as intended, so we've removed it entirely. the wild king developers' notes: yesterday, we indicated that a hotfix reduced the wild king's health by 60%. this was a typo and the reduction of 40% was what was intended."
},
["source"] = "https://worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-december-18-2026"
}
}
