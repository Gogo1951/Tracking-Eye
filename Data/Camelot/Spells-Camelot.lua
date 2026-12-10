local _, ns = ...

-- { spellId, key, source }
ns.TRACKING_SPELLS = {
	-- Druid Forms
	{ 768, "CAT", "Druid" }, -- Cat Form
	{ 783, "TRAVEL", "Druid" }, -- Travel Form
	{ 1066, "AQUATIC", "Druid" }, -- Aquatic Form
	-- Druid Tracking
	{ 5225, "DRUID_HUMANOIDS", "Druid" }, -- Track Humanoids (Cat Form only)
	-- Hunter Tracking
	{ 1494, "BEASTS", "Hunter" }, -- Track Beasts
	{ 19878, "DEMONS", "Hunter" }, -- Track Demons
	{ 19879, "DRAGONKIN", "Hunter" }, -- Track Dragonkin
	{ 19880, "ELEMENTALS", "Hunter" }, -- Track Elementals
	{ 19882, "GIANTS", "Hunter" }, -- Track Giants
	{ 19883, "HUMANOIDS", "Hunter" }, -- Track Humanoids
	{ 19884, "UNDEAD", "Hunter" }, -- Track Undead
	{ 19885, "HIDDEN", "Hunter" }, -- Track Hidden
	-- Warlock Tracking
	{ 5500, "SENSE_DEMONS", "Warlock" }, -- Sense Demons
	-- Paladin Tracking
	{ 5502, "SENSE_UNDEAD", "Paladin" }, -- Sense Undead
	-- Profession & Racial
	{ 2383, "HERBS", "Herbalism" }, -- Find Herbs
	{ 2580, "MINERALS", "Mining" }, -- Find Minerals
	{ 43308, "FISH", "Fishing" }, -- Find Fish
	{ 2481, "TREASURE", "Dwarf" }, -- Find Treasure
}

-- { creatureTypeId, ns.SPELLS keys in preference order }
ns.CREATURE_TYPE_DATA = {
	{ 1, { "BEASTS" } }, -- Beast
	{ 2, { "DRAGONKIN" } }, -- Dragonkin
	{ 3, { "DEMONS", "SENSE_DEMONS" } }, -- Demon
	{ 4, { "ELEMENTALS" } }, -- Elemental
	{ 5, { "GIANTS" } }, -- Giant
	{ 6, { "UNDEAD", "SENSE_UNDEAD" } }, -- Undead
	{ 7, { "HUMANOIDS" } }, -- Humanoid
}

-- { spellId, movementState }
ns.MOVEMENT_BUFF_SPELLS = {
	{ 2645, "ghostWolf" }, -- Ghost Wolf
	{ 5118, "cheetah" }, -- Aspect of the Cheetah
	{ 13159, "pack" }, -- Aspect of the Pack
}

-- [spellId] = true
ns.FARM_CYCLE_DEFAULTS = {
	[2383] = true, -- Find Herbs
	[2580] = true, -- Find Minerals
	[2481] = true, -- Find Treasure
}

--[[
How We Got the Data

Last Validated
	2026-12-09, wago.tools, WoW Forever 1.60.1.71346

Notes
	- TRACKING_SPELLS holds every tracking ability a player can learn on this client: the hunter's eight Track spells, the druid's Track Humanoids, the warlock's Sense Demons, the paladin's Sense Undead, Find Herbs and Find Minerals from the gathering professions, Find Fish from Fishing, and the Dwarf racial Find Treasure.
	- It also holds the druid forms that decide what Tracking Eye does: Cat Form, Travel Form and Aquatic Form. They're never cast: Cat Form gates the druid's Track Humanoids, and the travel forms tell Farm Mode the druid is travelling. Bear Form, Dire Bear Form and Moonkin Form decide nothing, so they're left out.
	- The druid's Track Humanoids works only in Cat Form.
	- key is the name code looks a spell up by (ns.SPELLS in Features/Utilities.lua); the form keys stay out of the list of tracking abilities.
	- source decides where a spell sits in the Farm Mode Abilities list: a class name puts it in that class's block (ns.FARM_ABILITY_CLASSES in Data/Data.lua), and a profession or racial puts it under Professions & Racial Abilities.
	- Left out: 8387 Find Herbs and 8388 Find Minerals, which track the same things as 2383 and 2580 but aren't granted by the profession or any item; and 1284017 Track Beasts and 1241115 Sense Undead, Forever-only copies of 1494 and 5502 that no skill line, spell or item grants.
	- Also left out: tracking that comes from an item instead of a learned ability, such as 4152 Detect Elven Gems (Goggles of Gem Hunting), 11992 Detect Gahz'ridian (Gahz'ridian Detector), 1246031 Hunting Kobolds (Kobold Tracking Kit) and the Detect Undead and Detect Demon draughts, and timed buffs from NPCs or tests, such as Ryson's All Seeing Eye and Winterax Wisdom. None is an ability a player can cast from the spellbook.
	- CREATURE_TYPE_DATA lists Target Tracking's candidates for each creature type, in preference order, and each character hunts with the first one it knows (ns.CREATURE_TYPE_SPELLS in Features/Utilities.lua). It's keyed by creature type ID, which is the same in every locale and on every client. The druid's Track Humanoids is left out on purpose: a hunt can't cast it outside Cat Form. Creature types with no tracking ability, such as Critter, Mechanical and Totem, have no row.
	- MOVEMENT_BUFF_SPELLS holds the movement buffs, other than druid forms, that last until cancelled and count as travelling for Farm Mode: the hunter's Aspect of the Cheetah and Aspect of the Pack, and the shaman's Ghost Wolf, each detected by its buff. Timed speed boosts such as Sprint and Dash end on their own, so they're left out, and so are passive speed bonuses such as Quickness and Pursuit of Justice, which never switch off.
	- movementState is the Farm Mode condition the buff counts as (ns.MOVEMENT_STATE_TOGGLES in Data/Data.lua). The druid's travel forms come from the form rows in TRACKING_SPELLS instead.
	- FARM_CYCLE_DEFAULTS is Farm Mode's starting rotation, read into the profile's farmCycleSpells in Data/Default-Settings.lua: Find Herbs, Find Minerals and Find Treasure are on, and every other ability is off. A key added here switches on for existing characters who never saved one.
	- Find Fish stays off in the rotation: the fishing-pole option under Persistent Tracking brings it up whenever a pole is in hand.
	- Find Treasure is a Dwarf racial, so it only reaches the rotation on a character that knows it: BuildCycleCache in Features/Farm-Mode.lua requires IsPlayerSpell.
	- The SQL ran against wotlk-db, another flavor's database, so it's a lead rather than this client's truth: it lists every flavor's IDs, and TRACKING_SPELLS keeps only the ones this client's Validate Data report confirms.

SQL (CMaNGOS)
	TRACKING_SPELLS, run against wotlk-db:

	SELECT
	    Id        AS spell_id,
	    SpellName AS spell_name,
	    CASE
	        WHEN Id IN (768, 783, 1066, 33943, 40120, 5225)         THEN 'Druid'
	        WHEN Id IN (1494, 19878, 19879, 19880, 19882, 19883,
	                    19884, 19885)                                THEN 'Hunter'
	        WHEN Id = 5500                                           THEN 'Warlock'
	        WHEN Id = 5502                                           THEN 'Paladin'
	        WHEN Id = 2383                                           THEN 'Herbalism'
	        WHEN Id = 2580                                           THEN 'Mining'
	        WHEN Id = 43308                                          THEN 'Fishing'
	        WHEN Id = 2481                                           THEN 'Dwarf'
	    END AS source
	FROM spell_template
	WHERE Id IN (
	    768, 783, 1066, 33943, 40120, 43308, 2383, 2580, 2481, 1494, 19878, 19879, 19880, 19882, 19885, 19883, 19884, 5225, 5500, 5502
	)
	ORDER BY FIELD(source,'Druid','Hunter','Warlock','Paladin','Herbalism','Mining','Fishing','Dwarf'), Id;

	CREATURE_TYPE_DATA, MOVEMENT_BUFF_SPELLS:
	TODO: Add SQL Query

	FARM_CYCLE_DEFAULTS is hand-picked, so no query applies.

Wowhead
	None.

wago.tools
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/SpellEffect?build=1.60.1.71346
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.71346
	https://wago.tools/db2/SkillLine?build=1.60.1.71346
	https://wago.tools/db2/SpellLevels?build=1.60.1.71346
	https://wago.tools/db2/SpellMisc?build=1.60.1.71346
	https://wago.tools/db2/SpellDuration?build=1.60.1.71346
	https://wago.tools/db2/CreatureType?build=1.60.1.71346
	https://wago.tools/db2/ItemEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemSparse?build=1.60.1.71346

QuestieDB
	None.
]]
