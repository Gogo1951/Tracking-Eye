local _, ns = ...

local L = ns.L

--------------------------------------------------------------------------------
-- Pause Reporting
--------------------------------------------------------------------------------

--[[
    True while the mouse is over something showing a tooltip. Farm Mode holds off
    then, so a cycle cast never fires under the player mid-inspection.

    Our own mini-map menu holds it too, but is checked apart, by
    ns.IsOwnMenuShowing, and is never reported as a pause: opening the menu is how
    the player reads the Farm Mode Status, so the status says what Farm Mode is
    doing apart from the menu. A tooltip drawn by one of the menu's own rows
    counts as the menu, not as another tooltip.
]]
local function IsOwnTooltipOwner(owner)
	return owner ~= nil and ns.IsMenuFrame ~= nil and ns.IsMenuFrame(owner)
end

function ns.IsTooltipShowing()
	if not GameTooltip or not GameTooltip:IsVisible() then
		return false
	end
	return not IsOwnTooltipOwner(GameTooltip:GetOwner())
end

function ns.IsOwnMenuShowing()
	return ns.IsMenuShown ~= nil and ns.IsMenuShown() or false
end

--[[
    Frames that block play but are not registered in UIPanelWindows, so the sweep
    below cannot see them.
]]
local EXTRA_BLOCKING_FRAMES = {
	"GameMenuFrame",
	"SettingsPanel",
	"InterfaceOptionsFrame",
	"VideoOptionsFrame",
	"KeyBindingFrame",
	"StaticPopup1",
}

--[[
    True while any full window is on screen — merchant, mailbox, auction house,
    quest, gossip, bank, trade, the game menu, Blizzard's options. Farm Mode holds
    off for all of them: the player is reading or transacting, not farming, and a
    cast fired underneath can close what they are looking at.

    Driven off UIPanelWindows rather than a hand-written frame list, so every
    standard window is covered at once and stays covered when Blizzard adds one.
]]
function ns.IsBlockingWindowOpen()
	if UIPanelWindows then
		for name in pairs(UIPanelWindows) do
			local frame = _G[name]
			if frame and frame.IsShown and frame:IsShown() then
				return true
			end
		end
	end

	for _, name in ipairs(EXTRA_BLOCKING_FRAMES) do
		local frame = _G[name]
		if frame and frame.IsShown and frame:IsShown() then
			return true
		end
	end

	return false
end

--[[
    True while an open window holds Farm Mode: never with Pause While a Window
    Is Open switched off, for a player who keeps the world map open, say on a
    second monitor. The options window holds Farm Mode either way, on its own.
]]
function ns.IsFarmHeldByWindow()
	if not ns.db or not ns.db.profile.farmPauseForWindows then
		return false
	end
	return ns.IsBlockingWindowOpen()
end

--[[
    Which movement states would start the cycle, phrased as what the player is
    not currently doing. Only the states this class can reach and this flavor can
    detect are considered, so a mage is never told about Ghost Wolf nor a Retail
    hunter about Aspect of the Cheetah, and a class that owns several names
    the first one switched on in ns.CLASS_STATE_ORDER. One precomposed sentence
    per pair rather than fragments joined at runtime: a comma-spliced sentence
    assembled from pieces cannot be translated correctly.
]]
local FOOT_REASONS = {
	mounted = "FARM_PAUSED_NOT_MOUNTED",
	travelForms = "FARM_PAUSED_NOT_TRAVEL",
	cheetah = "FARM_PAUSED_NOT_ASPECT_NAMED",
	pack = "FARM_PAUSED_NOT_ASPECT_NAMED",
	ghostWolf = "FARM_PAUSED_NOT_GHOST_WOLF_NAMED",
	mountedTravelForms = "FARM_PAUSED_NOT_MOUNTED_TRAVEL",
	mountedCheetah = "FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED",
	mountedPack = "FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED",
	mountedGhostWolf = "FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED",
}

-- The player is in this state, but its own toggle is switched off.
local STATE_OFF_REASONS = {
	mounted = "FARM_PAUSED_MOUNTED_OFF",
	travelForms = "FARM_PAUSED_TRAVEL_OFF",
	cheetah = "FARM_PAUSED_ASPECT_OFF_NAMED",
	pack = "FARM_PAUSED_ASPECT_OFF_NAMED",
	ghostWolf = "FARM_PAUSED_GHOST_WOLF_OFF_NAMED",
}

-- Returns the reason key, then the movement state whose buff its sentence names.
local function GetMovementReason(movementState)
	local db = ns.db.profile

	if movementState ~= "foot" then
		return STATE_OFF_REASONS[movementState], movementState
	end

	-- On foot with the on-foot toggle off: name the states that would start it.
	local classState
	for _, state in ipairs(ns.CLASS_STATE_ORDER) do
		if
			ns.IsPlayerClass(ns.MOVEMENT_STATE_CLASS[state])
			and db[ns.MOVEMENT_STATE_TOGGLES[state]]
			and ns.IsMovementStateDetectable(state)
		then
			classState = state
			break
		end
	end

	if db.farmMounted then
		if classState then
			return FOOT_REASONS["mounted" .. classState:gsub("^%l", string.upper)], classState
		end
		return FOOT_REASONS.mounted
	end
	if classState then
		return FOOT_REASONS[classState], classState
	end
	return "FARM_PAUSED_NO_STATES"
end

-- ns.GetEmptyCycleKind -> the pause reason that explains it.
local EMPTY_CYCLE_REASONS = {
	none = "FARM_PAUSED_NO_ABILITIES",
	unlearned = "FARM_PAUSED_NOT_LEARNED",
	catForm = "FARM_PAUSED_CAT_FORM_NAMED",
}

--[[
    Reason keys whose sentence names a movement state's buff. Cheetah and Pack
    share one sentence, so the buff comes from the state ns.GetFarmPauseReason
    returns beside the key, never from the key.
]]
local STATE_NAMED_REASONS = {
	FARM_PAUSED_NOT_ASPECT_NAMED = true,
	FARM_PAUSED_NOT_GHOST_WOLF_NAMED = true,
	FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED = true,
	FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED = true,
	FARM_PAUSED_ASPECT_OFF_NAMED = true,
	FARM_PAUSED_GHOST_WOLF_OFF_NAMED = true,
}

-- The sentence for a reason and state from ns.GetFarmPauseReason, with its game names filled in.
function ns.FormatFarmPauseReason(reason, state)
	if reason == EMPTY_CYCLE_REASONS.catForm then
		return L[reason]:format(ns.GetCatFormNames())
	end
	if STATE_NAMED_REASONS[reason] then
		return L[reason]:format(ns.GetMovementStateName(state))
	end
	return L[reason]
end

--[[
    Why Farm Mode is sitting idle right now, as a locale key, or nil when the
    cycle is free to run. A movement reason also returns the movement state
    whose buff its sentence names. Farm Mode switched off is not a pause — the
    menu reports Off for that.
]]
function ns.GetFarmPauseReason()
	if not ns.db or not ns.db.profile.farmMode then
		return nil
	end

	if UnitIsDeadOrGhost("player") then
		return "FARM_PAUSED_DEAD"
	end

	local _, isFarming, movementState = ns.GetPlayerStates()

	if movementState == "taxi" then
		return "FARM_PAUSED_TAXI"
	end

	-- Each place reports only while Safety Conditionals doesn't let the cycle run there.
	local zoneHold = ns.GetFarmZoneHold()
	if zoneHold == "dungeon" or zoneHold == "battleground" then
		return "FARM_PAUSED_INSTANCE"
	elseif zoneHold == "resting" then
		return "FARM_PAUSED_RESTING"
	end

	if ns.GetFarmCycleCount and ns.GetFarmCycleCount() == 0 then
		return EMPTY_CYCLE_REASONS[ns.GetEmptyCycleKind()]
	end

	if not isFarming then
		return GetMovementReason(movementState)
	end

	-- Everything below is transient. A hold with a Safety Conditionals switch reports only while that switch is off.
	local profile = ns.db.profile
	if ns.IsOptionsPanelOpen and ns.IsOptionsPanelOpen() then
		return "FARM_PAUSED_OPTIONS"
	end
	if ns.IsFarmHeldByWindow() then
		return "FARM_PAUSED_WINDOW"
	end
	if profile.farmPauseTooltip and ns.IsTooltipShowing() then
		return "FARM_PAUSED_TOOLTIP"
	end
	-- A fight that starts while mounted pauses as combat too, like any other fight.
	if profile.farmPauseCombat and UnitAffectingCombat("player") then
		return "FARM_PAUSED_COMBAT"
	end
	if ns.IsPlayerCasting() then
		return "FARM_PAUSED_CASTING"
	end
	if IsStealthed() then
		return "FARM_PAUSED_STEALTHED"
	end
	if ns.state.lootWindowOpen then
		return "FARM_PAUSED_LOOTING"
	end
	if GetCursorInfo() then
		return "FARM_PAUSED_CURSOR"
	end
	if profile.farmPauseTarget and ns.HasAttackableTarget() then
		return "FARM_PAUSED_TARGET"
	end
	if profile.farmPauseStandingStill and not ns.IsPlayerMoving() then
		return "FARM_PAUSED_STANDING_STILL"
	end

	return nil
end
