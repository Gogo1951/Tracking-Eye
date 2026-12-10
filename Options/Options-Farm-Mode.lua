local _, ns = ...

local L = ns.L
local GetColor = ns.GetColor
local Kit = ns.OptionsKit

--[[
    Cycle interval choices, 2 to 10 seconds in half-second steps, built once at
    load. Half-second multiples are exact in binary, so the keys always match what
    the ticker stores. CYCLE_SORTING is not optional: AceConfigDialog hands it
    straight to the Dropdown widget, and without it the numeric keys fall back to
    string sorting, which puts "10" ahead of "2".
]]
local CYCLE_VALUES = {}
local CYCLE_SORTING = {}
for halfSeconds = ns.FARM_INTERVAL_MIN * 2, ns.FARM_INTERVAL_MAX * 2 do
	local seconds = halfSeconds * ns.FARM_INTERVAL_STEP
	CYCLE_VALUES[seconds] = L["MENU_CYCLE_EVERY"]:format(ns.FormatFarmInterval(seconds))
	CYCLE_SORTING[#CYCLE_SORTING + 1] = seconds
end

--[[
    Enable Farm Mode is the panel's master switch: everything below it hides
    outright when Farm Mode is off, so the page is the toggle and nothing else.
    Every gated widget shares that one condition.
]]
local function FarmOff()
	return not (ns.db and ns.db.profile.farmMode)
end

-- A Movement Conditionals toggle bound to one profile field, hidden where this flavor can't detect its state.
local function ConditionToggle(field, name, desc, order, state)
	return {
		type = "toggle",
		name = name,
		desc = desc,
		order = order,
		width = "full",
		hidden = function()
			return FarmOff() or (state ~= nil and not ns.IsMovementStateDetectable(state))
		end,
		get = function()
			return ns.db and ns.db.profile[field]
		end,
		set = function(_, value)
			if ns.db then
				ns.db.profile[field] = value
			end
			ns.RefreshSettings()
		end,
	}
end

--[[
    A Safety Conditionals toggle. Its field saves whether Farm Mode pauses
    there, so the toggle shows the opposite: ticked means Farm Mode keeps cycling.
]]
local function PauseToggle(field, name, desc, order)
	return {
		type = "toggle",
		name = name,
		desc = desc,
		order = order,
		width = "full",
		hidden = FarmOff,
		get = function()
			return not (ns.db and ns.db.profile[field])
		end,
		set = function(_, value)
			if ns.db then
				ns.db.profile[field] = not value
			end
			ns.RefreshSettings()
		end,
	}
end

local function SpellLabel(spellId, name, suffix)
	local texture = C_Spell.GetSpellTexture(spellId) or ns.ICON_DEFAULT
	local label = string.format("|T%s:16|t %s", texture, name)
	if suffix then
		label = label .. "  " .. GetColor("MUTED") .. suffix .. "|r"
	end
	return label
end

-- "Hunter: Aspect of the Cheetah", from the class that owns the state and the state's own buff.
local function ClassStateLabel(state)
	return L["OPTIONS_FARM_CLASS_STATE"]:format(
		ns.GetClassNameText(ns.MOVEMENT_STATE_CLASS[state]),
		ns.GetMovementStateName(state)
	)
end

--[[
    The druid forms Travel Forms covers besides Travel Form itself, named only
    where this flavor's data has them and the client names them apart from
    Travel Form, as Retail doesn't. Nil when there are none.
]]
local function TravelFormsDescription()
	local travelName = ns.GetSpellNameText(ns.SPELLS.TRAVEL)
	local others = {}
	for _, key in ipairs({ "AQUATIC", "FLIGHT" }) do
		local name = ns.GetSpellNameText(ns.SPELLS[key])
		if name ~= "" and name ~= travelName then
			others[#others + 1] = name
		end
	end
	if #others == 2 then
		return L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"]:format(others[1], others[2])
	elseif #others == 1 then
		return L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"]:format(others[1])
	end
	return nil
end

-- The mini-map menu's Movement Conditionals rows reuse both, so they read exactly as the options do.
ns.GetFarmClassStateLabel = ClassStateLabel
ns.GetFarmTravelFormsDescription = TravelFormsDescription

--------------------------------------------------------------------------------
-- Farm Ability Groups
--------------------------------------------------------------------------------

-- The first group: every source ns.FARM_ABILITY_CLASSES doesn't name (professions, racials).
local GENERAL_GROUP = "GENERAL"

local SOURCE_CLASS = {}
local GROUP_ORDER = { GENERAL_GROUP }
for _, entry in ipairs(ns.FARM_ABILITY_CLASSES) do
	SOURCE_CLASS[entry.source] = entry.class
	GROUP_ORDER[#GROUP_ORDER + 1] = entry.class
end

-- A class heading takes the class's color and the client's own name for it, so it localizes for free.
local function GroupLabel(group)
	if group == GENERAL_GROUP then
		return GetColor("TITLE") .. L["OPTIONS_FARM_GROUP_GENERAL"] .. "|r"
	end
	local name = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[group] or group
	local hex = ns.CLASS_COLORS[group]
	return hex and ("|cff" .. hex .. name .. "|r") or name
end

local function AbilityToggle(id, name, order)
	return {
		type = "toggle",
		--[[
			The hover shows the ability's own in-game tooltip, so the one catch worth
			a note (the druid's tracking cycles only in Cat Form) sits on the panel,
			muted beside the name.
		]]
		name = SpellLabel(
			id,
			name,
			ns.CAT_FORM_ONLY[id] and L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"]:format(ns.GetSpellNameText(ns.SPELLS.CAT))
				or nil
		),
		tooltipHyperlink = "spell:" .. id,
		order = order,
		width = "full",
		get = function()
			return ns.db and ns.db.profile.farmCycleSpells and ns.db.profile.farmCycleSpells[id] or false
		end,
		set = function(_, value)
			if ns.db and ns.db.profile.farmCycleSpells then
				--[[
					Store an explicit boolean, never nil. AceDB re-adds a
					default-true entry for any absent default key on the next
					login, so a disabled Herbs/Minerals must be recorded as
					false to survive.
				]]
				ns.db.profile.farmCycleSpells[id] = value and true or false
				ns.InvalidateFarmCache()
			end
			ns.RefreshSettings()
		end,
	}
end

--[[
    Include Persistent Tracking Ability, then one bordered group per source in
    GROUP_ORDER, the way Control Freak groups its abilities. Each group is its
    own named inline group, so its caption is the class heading; a group with
    nothing to list is left out. Nothing hides while Farm Mode is off: like
    Good to Go's sub-panels, these are choices worth making before turning it on.
]]
local function AddFarmAbilityGroups(args, order)
	--[[
		Leads the list rather than sitting among the spells: it is a rule about the
		rotation, not a spell of its own, so it carries no icon. Always shown and
		never grayed — with no ability selected it simply has nothing to add.
	]]
	args.persistentAbility = {
		type = "toggle",
		name = L["OPTIONS_FARM_PERSISTENT"],
		desc = L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"],
		order = order,
		width = "full",
		get = function()
			return ns.db and ns.db.profile.farmIncludePersistent
		end,
		set = function(_, value)
			if ns.db then
				ns.db.profile.farmIncludePersistent = value
				ns.InvalidateFarmCache()
			end
			ns.RefreshSettings()
		end,
	}
	args.spacePersistentAbility = Kit.Spacer(order + 0.5)

	--[[
		Every tracking spell this client has is listed, learned or not: the list
		saves to the profile, which characters of any class can share, and the
		cycle leaves out whatever this character hasn't learned.
	]]
	local groups = {}
	for _, id in ipairs(ns.TRACKING_IDS) do
		local name = C_Spell.GetSpellName(id)
		if name then
			local group = SOURCE_CLASS[ns.TRACKING_SOURCE[id]] or GENERAL_GROUP
			groups[group] = groups[group] or {}
			table.insert(groups[group], { id = id, name = name })
		end
	end

	local groupOrder = order + 1
	for _, group in ipairs(GROUP_ORDER) do
		local spells = groups[group]
		if spells then
			table.sort(spells, function(a, b)
				return a.name < b.name
			end)
			local groupArgs = {}
			for index, data in ipairs(spells) do
				groupArgs["spell_" .. data.id] = AbilityToggle(data.id, data.name, index)
			end
			args["abilities" .. group] = {
				type = "group",
				name = GroupLabel(group),
				inline = true,
				order = groupOrder,
				args = groupArgs,
			}
			groupOrder = groupOrder + 1
		end
	end
end

--------------------------------------------------------------------------------
-- Farm Mode Panel
--------------------------------------------------------------------------------

-- Page order: the description, the switch and its sub-options (Cycle Speed among them), then Movement Conditionals, then Safety Conditionals.
function ns.BuildFarmModeOptions()
	local args = {
		descFarm = Kit.Desc(L["OPTIONS_FARM_MODE_DESCRIPTION"], 1),
		spaceFarmMode1 = Kit.Spacer(2),
		enableFarm = Kit.FeatureSwitch("farmMode", 3),
		muteCycleSoundRow = Kit.SubToggleRow(3.1, FarmOff, {
			type = "toggle",
			name = L["OPTIONS_SILENCE_TRACKING_SOUNDS"],
			desc = L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"],
			get = function()
				return ns.db and ns.db.profile.muteCycleSound
			end,
			set = function(_, value)
				if ns.db then
					ns.db.profile.muteCycleSound = value
				end
				-- Switching it off restores sound now, not at the end of the current window.
				if not value and ns.RestoreCycleSoundNow then
					ns.RestoreCycleSoundNow()
				end
				ns.RefreshSettings()
			end,
		}),
		zoomOutRow = Kit.SubToggleRow(3.2, FarmOff, {
			type = "toggle",
			name = L["OPTIONS_ZOOM_MINIMAP_OUT"],
			desc = L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"],
			get = function()
				return ns.db and ns.db.global.farmZoomOut
			end,
			set = function(_, value)
				if ns.db then
					ns.db.global.farmZoomOut = value
				end
				ns.RefreshSettings()
			end,
		}),
		cycleSpeedRow = Kit.SubLabelRow(3.3, FarmOff, L["OPTIONS_CYCLE_SPEED"], {
			type = "select",
			desc = L["OPTIONS_CYCLE_SPEED_DESCRIPTION"],
			style = "dropdown",
			values = CYCLE_VALUES,
			sorting = CYCLE_SORTING,
			-- A stored value that isn't a choice shows the default; the ticker keeps it until the player picks.
			get = Kit.GetChoice("profile", "farmInterval", CYCLE_VALUES, ns.DATABASE_DEFAULTS.profile.farmInterval),
			set = function(_, value)
				if ns.db then
					ns.db.profile.farmInterval = value
				end
				ns.RestartFarmTicker()
				ns.RefreshSettings()
			end,
		}),
		spaceFarmModeEnable = Kit.Spacer(3.5, FarmOff),

		-- Movement Conditionals; Abilities have a panel of their own, under this one.
		headerFarmActivate = Kit.Header(L["OPTIONS_FARM_MOVEMENT_CONDITIONS"], 20, FarmOff),
		spaceFarmActivate = Kit.Spacer(20.5, FarmOff),
		descFarmActivate = Kit.Desc(L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"], 20.6, FarmOff),
		spaceFarmActivateDesc = Kit.Spacer(20.7, FarmOff),
		farmMounted = ConditionToggle(
			"farmMounted",
			L["OPTIONS_FARM_MOUNTED"],
			L["OPTIONS_FARM_MOUNTED_DESCRIPTION"],
			21
		),
		farmNotMounted = ConditionToggle(
			"farmNotMounted",
			L["OPTIONS_FARM_NOT_MOUNTED"],
			L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"],
			22
		),
		--[[
				The class forms sit apart, each labeled with its class. They are
				offered to every class, not only the one that owns the state: these
				save to the profile, which characters of any class can share, and a
				state this character never enters simply never starts the cycle.
				Only a state this flavor's data can't detect is hidden.
			]]
		spaceFarmClassForms = Kit.Spacer(22.5, FarmOff),
		farmTravelForms = ConditionToggle(
			"farmTravelForms",
			L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"]:format(ns.GetClassNameText("DRUID")),
			TravelFormsDescription(),
			23,
			"travelForms"
		),
		farmCheetah = ConditionToggle(
			"farmCheetah",
			ClassStateLabel("cheetah"),
			L["OPTIONS_FARM_CHEETAH_DESCRIPTION"],
			24,
			"cheetah"
		),
		farmPack = ConditionToggle(
			"farmPack",
			ClassStateLabel("pack"),
			L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"],
			24.1,
			"pack"
		),
		farmGhostWolf = ConditionToggle(
			"farmGhostWolf",
			ClassStateLabel("ghostWolf"),
			L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"],
			25,
			"ghostWolf"
		),
		-- While Standing Still closes Movement Conditionals.
		farmPauseStandingStill = PauseToggle(
			"farmPauseStandingStill",
			L["OPTIONS_FARM_ALLOW_STANDING_STILL"],
			L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"],
			26
		),

		-- Safety Conditionals: each place or moment Farm Mode pauses on its own, every one off by default and none gated by class.
		headerFarmSafety = Kit.Header(L["OPTIONS_FARM_SAFETY_CONDITIONS"], 30, FarmOff),
		spaceFarmSafety = Kit.Spacer(30.5, FarmOff),
		descFarmSafety = Kit.Desc(L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"], 30.6, FarmOff),
		spaceFarmSafetyDesc = Kit.Spacer(30.7, FarmOff),
		farmPauseResting = PauseToggle(
			"farmPauseResting",
			L["OPTIONS_FARM_ALLOW_RESTING"],
			L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"],
			31
		),
		farmPauseDungeons = PauseToggle(
			"farmPauseDungeons",
			L["OPTIONS_FARM_ALLOW_DUNGEONS"],
			L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"],
			32
		),
		farmPauseBattlegrounds = PauseToggle(
			"farmPauseBattlegrounds",
			L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"],
			L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"],
			33
		),
		farmPauseCombat = PauseToggle(
			"farmPauseCombat",
			L["OPTIONS_FARM_ALLOW_COMBAT"],
			L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"],
			34
		),
		farmPauseStealth = PauseToggle(
			"farmPauseStealth",
			L["OPTIONS_FARM_ALLOW_STEALTH"],
			L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"],
			35
		),
		farmPauseTarget = PauseToggle(
			"farmPauseTarget",
			L["OPTIONS_FARM_ALLOW_TARGET"],
			L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"],
			36
		),
		farmPauseTooltip = PauseToggle(
			"farmPauseTooltip",
			L["OPTIONS_FARM_ALLOW_TOOLTIP"],
			L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"],
			37
		),
		farmPauseForWindows = PauseToggle(
			"farmPauseForWindows",
			L["OPTIONS_FARM_ALLOW_WINDOWS"],
			L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"],
			38
		),
	}
	return {
		type = "group",
		name = L["TAB_FARM_MODE"],
		args = args,
	}
end

--------------------------------------------------------------------------------
-- Farm Abilities Panel
--------------------------------------------------------------------------------

--[[
    Under Farm Mode: which abilities the cycle rotates through. Page order: the
    status line while Farm Mode is off, the description, Include Persistent
    Tracking Ability, then one group per source.
    Its title names its parent (Kit.SubPanelTitle); the tree label is the plain
    name.
]]
function ns.BuildFarmAbilitiesOptions()
	local args = {
		-- Only while Farm Mode is off; the ticks below stay editable, so they can be set up first.
		statusFarmOff = Kit.StatusLine(function()
			if not FarmOff() then
				return nil
			end
			return L["OPTIONS_FEATURE_OFF_STATUS"]:format(ns.OptionsStatusName(L["TAB_FARM_MODE"]), L["TAB_FARM_MODE"])
		end, 0.5),
		spaceStatusFarmOff = Kit.Spacer(0.6, function()
			return not FarmOff()
		end),
		descFarmAbilities = Kit.Desc(L["OPTIONS_FARM_ABILITIES_DESCRIPTION"], 1),
		spaceFarmAbilities = Kit.Spacer(2),
	}
	AddFarmAbilityGroups(args, 3)

	return {
		type = "group",
		name = Kit.SubPanelTitle(L["TAB_FARM_MODE"], L["TAB_FARM_ABILITIES"]),
		args = args,
	}
end
