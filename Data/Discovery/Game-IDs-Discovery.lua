local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- itemId -- Item Name
ns.SAMPLE_HERB_ITEM_ID = 2447 -- Peacebloom

--[[
How We Got the Data

Last Validated
	2026-12-09, wago.tools, Season of Discovery 1.15.9.71313

Notes
	- SAMPLE_HERB_ITEM_ID is the herb whose name the Come & Get It Example line drafts (Options/Options-Come-and-Get-It.lua). Peacebloom is a herb node every gatherer meets first, and the item shares the node's name, so the client supplies the name in every locale.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/ItemSparse?build=1.15.9.71313

QuestieDB
	None.
]]
