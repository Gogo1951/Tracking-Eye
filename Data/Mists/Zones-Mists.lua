local _, ns = ...

-- [instanceMapId] = true
ns.RESTRICTED_MAP_IDS = {
	[369] = true, -- Deeprun Tram
	[1043] = true, -- Brawl'gar Arena
}

--[[
How We Got the Data

Last Validated
	2026-12-09, wago.tools, MoP Classic 5.5.4.71317

Notes
	- RESTRICTED_MAP_IDS lists maps that count as an instance for Farm Mode even though IsInInstance says otherwise (ns.GetFarmZoneHold in Features/Utilities.lua): the Deeprun Tram, the enclosed tram between Stormwind and Ironforge, and Brawl'gar Arena, the Horde Brawler's Guild arena under Orgrimmar.
	- Both rows show InstanceType 0 (no instance) on wago.tools' Map table, so IsInInstance reads them as open world. Brawl'gar Arena's row, map 1043, was read there on 2026-12-09, build 5.5.4.71317 (issue #36).
	- It's keyed by instance map ID, the eighth return of GetInstanceInfo. No client API looks a map ID up, so Validate Data confirms only the row count.
	- The other enclosed maps that aren't instances are left out: the unused Stormwind Prison, and the Alliance and Horde PvP Barracks, which no player enters, since the halls players visit stand inside Stormwind City and Orgrimmar. Transport maps (MapType 3 on the Map table) are left out too: The Skybag in Brawl'gar Arena and two test transports. No Alliance Brawler's Guild map is on this client's Map table.
	- The row started as a copy of Data/TBC/.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Map?build=5.5.4.71317

QuestieDB
	None.
]]
