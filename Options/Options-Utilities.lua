local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

--[[
    Every feature, in the order the root panel's Features section and the
    mini-map menu draw them: the three blocks, then the More Features rows. Each
    names its setting (in ns.db.profile or ns.db.global), its menu name, its
    Enable switch's caption and description, and
    `apply`, which turns it on or off; `gate`, when given, is true when this
    character can use it. Each has its own options panel, in this order. A More
    Features row with opensOptions (the panel's ns.OPTIONS_REGISTRY key) shows On
    or Off but opens that panel on a click, so its settings are set up there
    (README-Notes → Free Placement Mode opens options). `icon` leads its switch in
    the root panel's Features section; every one ships in Classic Era. Options-Kit
    builds every Enable switch from this list (Kit.FeatureSwitch).
]]
ns.FEATURES = {
	{
		store = "profile",
		setting = "persistentTracking",
		icon = "Interface\\Icons\\Spell_Holy_Resurrection",
		name = "PERSISTENT_TRACKING",
		caption = "OPTIONS_ENABLE_PERSISTENT",
		desc = "OPTIONS_ENABLE_PERSISTENT_DESCRIPTION",
		block = true,
		apply = function(value)
			ns.SetPersistentTracking(value)
		end,
	},
	{
		store = "profile",
		setting = "farmMode",
		icon = 136243, -- trade_engineering, by file ID
		name = "TAB_FARM_MODE",
		caption = "OPTIONS_ENABLE_FARM",
		desc = "OPTIONS_ENABLE_FARM_DESCRIPTION",
		block = true,
		gate = function()
			return ns.KnowsFarmCycle()
		end,
		apply = function(value)
			ns.db.profile.farmMode = value
		end,
	},
	{
		store = "profile",
		setting = "targetTracking",
		icon = 132177, -- Ability_Hunter_MasterMarksman, by file ID
		name = "TARGET_TRACKING",
		caption = "OPTIONS_ENABLE_TARGET_TRACKING",
		desc = "OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION",
		block = true,
		gate = function()
			return ns.KnowsHuntAbility()
		end,
		apply = function(value)
			ns.SetTargetTracking(value)
		end,
	},
	{
		store = "global",
		setting = "comeAndGetIt",
		icon = "Interface\\Icons\\Ability_Warrior_BattleShout",
		name = "TAB_COME_AND_GET_IT",
		caption = "OPTIONS_ENABLE_COME_AND_GET_IT",
		desc = "OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION",
		apply = function(value)
			ns.db.global.comeAndGetIt = value
		end,
	},
	{
		store = "global",
		setting = "freePlacement",
		icon = 135968, -- Spell_Holy_SealOfValor, by file ID
		name = "PLACEMENT_MODE",
		caption = "OPTIONS_ENABLE_FREE",
		desc = "OPTIONS_ENABLE_FREE_DESCRIPTION",
		opensOptions = "FreePlacement",
		apply = function(value)
			ns.db.global.freePlacement = value
			ns:ApplyMinimapButton()
		end,
	},
}

--------------------------------------------------------------------------------
-- Options-Kit Strings
--------------------------------------------------------------------------------

-- The strings Options-Kit draws, handed over once, localized (Options-Kit.md → Strings).
Kit.SetText({
	example = L["SAMPLE_EXAMPLE"],
	loading = L["LOADING_ITEM"],
	inCombat = L["CHAT_OPTIONS_IN_COMBAT"],
	reset = L["OPTIONS_RESET"],
})

--[[
    A Kit.StatusLine's feature name: gold, then back to silver for the rest of
    the line, since a color's |r ends the line's own silver too.
]]
function ns.OptionsStatusName(name)
	return Kit.Color("TITLE", name) .. ns.GetColor("HELP")
end
