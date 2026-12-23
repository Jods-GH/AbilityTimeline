-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3341] = private.BossTimings[3341] or {}
private.BossTimings[3341]["normal"] = {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 43,
["partition"] = 1,
["captureDigest"] = "88c60c5c1b66853cf0efd28219d8dbad4a9e30833443f69899ea718f548ce3f5",
["stages"] = {
[1] = {
["duration"] = 95.15,
["sourcePhaseID"] = 1,
["sampleCount"] = 43,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 249787,
["spellId"] = 1270650,
["name"] = "Lunar Fire",
["occurrence"] = 1,
["time"] = 9.824,
["minTime"] = 9.443,
["maxTime"] = 10.361,
["medianTime"] = 9.824,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1271351,
["name"] = "Lunar Mark",
["occurrence"] = 1,
["time"] = 13.831,
["minTime"] = 13.457,
["maxTime"] = 15.079,
["medianTime"] = 13.831,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1286114,
["name"] = "Starfall",
["occurrence"] = 1,
["time"] = 20.713,
["minTime"] = 20.518,
["maxTime"] = 21.691,
["medianTime"] = 20.713,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1271351,
["name"] = "Lunar Mark",
["occurrence"] = 2,
["time"] = 36.242,
["minTime"] = 35.331,
["maxTime"] = 41.363,
["medianTime"] = 36.242,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1286114,
["name"] = "Starfall",
["occurrence"] = 2,
["time"] = 39.568,
["minTime"] = 38.463,
["maxTime"] = 40.124,
["medianTime"] = 39.568,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1270650,
["name"] = "Lunar Fire",
["occurrence"] = 2,
["time"] = 42.26,
["minTime"] = 41.374,
["maxTime"] = 43.803,
["medianTime"] = 42.26,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1286114,
["name"] = "Starfall",
["occurrence"] = 3,
["time"] = 57.798,
["minTime"] = 56.534,
["maxTime"] = 58.37,
["medianTime"] = 57.798,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1271351,
["name"] = "Lunar Mark",
["occurrence"] = 3,
["time"] = 60.47,
["minTime"] = 58.493,
["maxTime"] = 61.023,
["medianTime"] = 60.47,
["sampleCount"] = 41
},
{
["npcId"] = 249787,
["spellId"] = 1271632,
["name"] = "Astral Bulwark",
["occurrence"] = 1,
["time"] = 63.291,
["minTime"] = 62.42,
["maxTime"] = 63.95,
["medianTime"] = 63.291,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1288388,
["name"] = "Lunar Cascade",
["occurrence"] = 1,
["time"] = 66.018,
["minTime"] = 65.076,
["maxTime"] = 66.595,
["medianTime"] = 66.018,
["sampleCount"] = 43
},
{
["npcId"] = 249787,
["spellId"] = 1271352,
["name"] = "Umbral Mark",
["occurrence"] = 1,
["time"] = 83.093,
["minTime"] = 81.96,
["maxTime"] = 84.146,
["medianTime"] = 83.093,
["sampleCount"] = 39
},
{
["npcId"] = 249787,
["spellId"] = 1270651,
["name"] = "Umbral Fire",
["occurrence"] = 1,
["time"] = 92.651,
["minTime"] = 92.312,
["maxTime"] = 93.661,
["medianTime"] = 92.651,
["sampleCount"] = 14
}
}
}
},
["collectionFingerprint"] = "51e2946130b99b41272944886245af183063e46f5d416232ca275f42034c1711",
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
