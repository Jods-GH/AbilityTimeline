-- This project has written permission from Warcraft Logs to aggregate and store this data.
-- Other projects wishing to use this data should contact Warcraft Logs first
-- and obtain their own permission.
-- Generated WCL cast-success observations.
local _, private = ...
private.BossTimings = private.BossTimings or {}
private.BossTimings[3338] = private.BossTimings[3338] or {}
private.BossTimings[3338]["normal"] = function() return {
["schemaVersion"] = 2,
["source"] = "Warcraft Logs",
["eventType"] = "cast",
["actorFilter"] = "boss",
["stageMode"] = "single-stage-fallback",
["sampleCount"] = 25,
["partition"] = 1,
["captureDigest"] = "0e2296ba78907247470981fb85efd6662387ccd21bf4f56eb64dfb4f5d9aab59",
["stages"] = {
[1] = {
["duration"] = 102.04,
["sourcePhaseID"] = 1,
["sampleCount"] = 25,
["completedSampleCount"] = 0,
["casts"] = {
{
["npcId"] = 250070,
["spellId"] = 1271848,
["name"] = "Gruesome Wail",
["occurrence"] = 1,
["time"] = 17.023,
["minTime"] = 15.782,
["maxTime"] = 20.634,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1315307,
["name"] = "Beseech the Mists",
["occurrence"] = 1,
["time"] = 33.352,
["minTime"] = 33.27,
["maxTime"] = 33.538,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1289927,
["name"] = "Renewing Fog",
["occurrence"] = 1,
["time"] = 33.379,
["minTime"] = 33.287,
["maxTime"] = 77.121,
["sampleCount"] = 11
},
{
["npcId"] = 250070,
["spellId"] = 1306438,
["name"] = "Mournful Blow",
["occurrence"] = 1,
["time"] = 35.215,
["minTime"] = 35.126,
["maxTime"] = 36.343,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1271848,
["name"] = "Gruesome Wail",
["occurrence"] = 2,
["time"] = 36.404,
["minTime"] = 33.613,
["maxTime"] = 53.424,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1271848,
["name"] = "Gruesome Wail",
["occurrence"] = 3,
["time"] = 53.435,
["minTime"] = 51.011,
["maxTime"] = 69.216,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1306438,
["name"] = "Mournful Blow",
["occurrence"] = 2,
["time"] = 70.421,
["minTime"] = 70.341,
["maxTime"] = 71.672,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1271848,
["name"] = "Gruesome Wail",
["occurrence"] = 4,
["time"] = 72.735,
["minTime"] = 66.776,
["maxTime"] = 88.665,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1315307,
["name"] = "Beseech the Mists",
["occurrence"] = 2,
["time"] = 77.061,
["minTime"] = 76.937,
["maxTime"] = 77.217,
["sampleCount"] = 25
},
{
["npcId"] = 250070,
["spellId"] = 1289927,
["name"] = "Renewing Fog",
["occurrence"] = 2,
["time"] = 77.072,
["minTime"] = 77.072,
["maxTime"] = 77.072,
["sampleCount"] = 1
},
{
["npcId"] = 250070,
["spellId"] = 1271848,
["name"] = "Gruesome Wail",
["occurrence"] = 5,
["time"] = 90.963,
["minTime"] = 83.804,
["maxTime"] = 95.916,
["sampleCount"] = 23
}
}
}
},
["collectionFingerprint"] = "0498bf3d8122093d4688878a1f8d2faf027a0ad12760820abe5abc9efb58ab0e",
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
} end
