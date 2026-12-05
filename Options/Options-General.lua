local _, ns = ...

local L = ns.L
local GetColor = ns.GetColor
local Kit = ns.OptionsKit
local Header, Desc, Spacer = Kit.Header, Kit.Desc, Kit.Spacer

local function NoBlizzardTrackingButton()
	return not (ns.HasBlizzardTrackingButton and ns.HasBlizzardTrackingButton())
end

--[[
    A binding cannot be set from an AceConfig panel, so each row shows the key
    the player bound, or a muted Not Bound, and a Set Key button that opens the
    game's Key Bindings list through ns:OpenKeyBindings (Features/Key-Bindings.lua).
    The binding names come from Bindings.xml's name attributes; the captions are
    the same BINDING_* strings the Key Bindings list prints. Core repaints this
    panel on UPDATE_BINDINGS, when the player changes a key.
]]
local KEY_BINDINGS = {
	-- { bindingName, captionKey, descKey }
	{ "TRACKINGEYE_CYCLE_FARM_ABILITY", "BINDING_CYCLE_FARM_ABILITY", "OPTIONS_KEYBINDS_DESCRIPTION" },
	{ "TRACKINGEYE_TOGGLE_FARM_MODE", "BINDING_TOGGLE_FARM_MODE", "OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION" },
	{
		"TRACKINGEYE_TOGGLE_TARGET_TRACKING",
		"BINDING_TOGGLE_TARGET_TRACKING",
		"OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION",
	},
}

-- The caption takes the label column, so each key and Set Key start where every other page's controls do.
local KEY_STATUS_WIDTH = 0.75
local KEY_BUTTON_WIDTH = 0.55

local function GetBindingStatus(bindingName)
	local key = GetBindingKey(bindingName)
	if not key then
		return GetColor("MUTED") .. NOT_BOUND .. "|r"
	end
	local text = (GetBindingText and GetBindingText(key)) or key
	return GetColor("TEXT") .. text .. "|r"
end

-- Each binding is its row (caption, key, Set Key), its description under it, and a blank line before the next.
local function AddKeyBindingRows(args, startOrder)
	local order = startOrder

	for index, entry in ipairs(KEY_BINDINGS) do
		local bindingName, captionKey, descKey = entry[1], entry[2], entry[3]

		if index > 1 then
			args["spaceKeyBinding" .. index] = Spacer(order)
			order = order + 0.01
		end

		args["rowKeyBinding" .. index] = Kit.Row(order, nil, {
			Kit.Label(Kit.Color("INFO", L[captionKey])),
			{
				type = "description",
				name = function()
					return GetBindingStatus(bindingName)
				end,
				fontSize = "medium",
				width = KEY_STATUS_WIDTH,
			},
			{
				type = "execute",
				name = L["OPTIONS_KEY_SET"],
				desc = L["OPTIONS_KEY_SET_DESCRIPTION"],
				width = KEY_BUTTON_WIDTH,
				func = function()
					ns:OpenKeyBindings()
				end,
			},
		})
		order = order + 0.01

		args["descKeyBinding" .. index] = Desc(GetColor("HELP") .. L[descKey] .. "|r", order)
		order = order + 0.01
	end
end

--[[
    The Features section: Kit.FeatureSwitches' pairs, each caption led by its
    feature's icon. The kit's own captions carry no icon, so the switches are
    built here from Kit.FeatureSwitch and laid out by Kit.Pairs.
]]
local function FeatureSwitches(order)
	local toggles = {}
	for _, feature in ipairs(ns.FEATURES) do
		local toggle = Kit.FeatureSwitch(feature.setting)
		toggle.name = "|T" .. feature.icon .. ":16|t " .. L[feature.name]
		toggles[#toggles + 1] = toggle
	end
	return Kit.Pairs(order, nil, toggles)
end

--------------------------------------------------------------------------------
-- General Options Panel
--------------------------------------------------------------------------------

--[[
    The root page, in the Style Guide's Main Page Layout order: intro, Welcome
    Message, Mini-map Button, Features (every feature's on/off switch, two to a
    line), Key Bindings and /Commands. Each Features switch is the same toggle
    that heads its feature's own panel (Kit.FeatureSwitch).

    Use the Default Tracking Button sits with Mini-map Button: it decides which
    mini-map button opens the menu, and shows only where the client has a
    Blizzard tracking button to take over.

    Order values are grouped in spaced blocks so sections can be reordered or
    extended without renumbering their neighbors.
]]
function ns.BuildGeneralOptions()
	local args = {
		descIntro = Desc(L["OPTIONS_DESCRIPTION"], 1),

		-- Welcome Message
		spaceWelcome0 = Spacer(10),
		enableWelcome = {
			type = "toggle",
			name = L["OPTIONS_ENABLE_WELCOME"],
			desc = L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"],
			order = 11,
			width = "full",
			get = function()
				return ns.db and ns.db.global.showWelcome
			end,
			set = function(_, value)
				if ns.db then
					ns.db.global.showWelcome = value
				end
				ns.RefreshSettings()
			end,
		},

		-- Mini-map Button
		enableMinimap = {
			type = "toggle",
			name = L["OPTIONS_ENABLE_MINIMAP"],
			desc = L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"],
			order = 13,
			width = "full",
			disabled = function()
				return ns.db and ns.db.global.freePlacement
			end,
			get = function()
				return not (ns.db and ns.db.global.minimap and ns.db.global.minimap.hide)
			end,
			set = function(_, value)
				if ns.db then
					ns.db.global.minimap.hide = not value
					ns:ApplyMinimapButton()
				end
				ns.RefreshSettings()
			end,
		},
		-- Only for a character with no tracking ability, whose mini-map button stays hidden (ns:ApplyMinimapButton).
		statusMinimapNoTracking = Kit.StatusLine(function()
			if ns.HasTrackingAbility() then
				return nil
			end
			return L["OPTIONS_MINIMAP_NO_TRACKING"]
		end, 13.4),
		-- Only while Free Placement Mode is on, which is what grays Enable Mini-map Button.
		statusMinimapFree = Kit.StatusLine(function()
			if not (ns.db and ns.db.global.freePlacement) then
				return nil
			end
			return L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"]:format(
				ns.OptionsStatusName(L["PLACEMENT_MODE"]),
				L["PLACEMENT_MODE"]
			)
		end, 13.5),
		hookBlizzardTracking = {
			type = "toggle",
			name = L["OPTIONS_HOOK_BLIZZARD"],
			desc = L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"],
			order = 14,
			width = "full",
			hidden = NoBlizzardTrackingButton,
			get = function()
				return ns.db and ns.db.global.hookBlizzardTracking
			end,
			set = function(_, value)
				if ns.db then
					ns.db.global.hookBlizzardTracking = value
					ns.ApplyBlizzardTrackingHook()
				end
				ns.RefreshSettings()
			end,
		},

		-- Features: every feature's switch, two to a line, its icon then its name alone.
		spaceFeatures0 = Spacer(20),
		headerFeatures = Header(L["OPTIONS_FEATURES_HEADER"], 21),
		spaceFeatures1 = Spacer(22),
		features = FeatureSwitches(23),

		-- Key Bindings: the rows fill 63 onward.
		spaceKeyBinds0 = Spacer(60),
		headerKeyBinds = Header(L["OPTIONS_KEYBINDS"], 61),
		spaceKeyBinds1 = Spacer(62),

		-- /Commands
		spaceCommands0 = Spacer(90),
		headerCommands = Header(L["OPTIONS_COMMANDS_HEADER"], 91),
		spaceCommands1 = Spacer(92),
		descCommands = Desc(
			GetColor("INFO") .. L["OPTIONS_COMMAND"] .. "|r" .. "  " .. L["OPTIONS_COMMAND_DESCRIPTION"],
			93
		),
	}

	AddKeyBindingRows(args, 63)

	return {
		name = L["ADDON_TITLE"],
		type = "group",
		args = args,
	}
end
