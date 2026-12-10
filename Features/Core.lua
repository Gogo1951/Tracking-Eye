local ADDON_NAME, ns = ...
local L = ns.L

local eventFrame = CreateFrame("Frame")

--------------------------------------------------------------------------------
-- Version
--------------------------------------------------------------------------------

--[[
    The nil branch is load-bearing: an unpackaged working copy reads the metadata
    back as nil, and testing for "@" first would error on exactly the local-dev
    path this exists for.
]]
local function GetVersion()
	local version = C_AddOns.GetAddOnMetadata(ADDON_NAME, "Version")
	if not version or version:find("@") then
		return "Dev"
	end
	return version
end

ns.Version = GetVersion()

--------------------------------------------------------------------------------
-- Welcome Message
--------------------------------------------------------------------------------

local function PrintWelcome()
	if not ns.db or not ns.db.global.showWelcome then
		return
	end
	ns:PrintMessage(L["CHAT_LOADED"]:format(ns.Version))
end

--------------------------------------------------------------------------------
-- Profile Apply
--------------------------------------------------------------------------------

--[[
    Re-applies everything that is not read live from the database, whenever the
    active profile changes, is copied over, or is reset. Registered by name
    against the three AceDB callbacks, so it is invoked as a method with the
    callback's own arguments, which it ignores.

    Anything applied imperatively has to be repeated here — the placement, the
    scale and shape, the ticker interval, and the Blizzard button hook, none of
    which re-read themselves — and a running Target Tracking hunt ends. The new
    profile's Persistent Tracking Ability is recast either way. It ends in
    ns.RefreshSettings: without that, an options panel or menu already on screen
    keeps showing the previous profile's values until the player clicks away and
    back.
]]
function ns:ApplyProfile()
	-- The new profile's per-state toggles change what isFarming resolves to.
	if ns.InvalidatePlayerStates then
		ns.InvalidatePlayerStates()
	end
	if ns.InvalidateFarmCache then
		ns.InvalidateFarmCache()
	end
	if ns.RestartFarmTicker then
		ns.RestartFarmTicker()
	end
	if ns.ApplyMinimapButton then
		ns:ApplyMinimapButton()
	end
	if ns.UpdateFreeFrameScale then
		ns.UpdateFreeFrameScale()
	end
	if ns.UpdateFreeFrameShape then
		ns.UpdateFreeFrameShape()
	end
	if ns.ApplyBlizzardTrackingHook then
		ns.ApplyBlizzardTrackingHook()
	end
	if ns.EndHunt then
		ns.EndHunt(true)
	end
	-- EndHunt recasts only when a hunt was running.
	if ns.TryRecastPersistent then
		ns.TryRecastPersistent()
	end
	ns.UpdateIcon()

	ns.RefreshSettings()
end

--------------------------------------------------------------------------------
-- Other-Client Characters
--------------------------------------------------------------------------------

--[[
    Characters from another game version, dropped without a word. AceDB keys
    a character "Name - Realm" on realm clients and "First Last" on the
    realm-free ones (WoW Forever), so a saved key shaped the other way from
    the one being played came from a copied WTF folder: its char section,
    its profile choice and, unless someone still uses it, its own profile go.
]]
local REALM_KEY_SEPARATOR = " - "

---@param characterKey any
---@param realmClient boolean
---@return boolean
local function IsOtherClientKey(characterKey, realmClient)
	if type(characterKey) ~= "string" then
		return true
	end
	return (characterKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil) ~= realmClient
end

---@param sv table # the saved table, or one of its namespaces
---@param realmClient boolean
---@param profilesInUse table<string, boolean>
---@return nil
local function PruneSavedTable(sv, realmClient, profilesInUse)
	local pruned = {}
	for _, section in ipairs({ "char", "profileKeys" }) do
		local characters = sv[section]
		if type(characters) == "table" then
			for characterKey in pairs(characters) do
				if IsOtherClientKey(characterKey, realmClient) then
					characters[characterKey] = nil
					pruned[characterKey] = true
				end
			end
		end
	end
	if type(sv.profiles) == "table" then
		for characterKey in pairs(pruned) do
			if not profilesInUse[characterKey] then
				sv.profiles[characterKey] = nil
			end
		end
	end
end

---@return nil
local function PruneOtherClientCharacters()
	local currentKey = ns.db.keys and ns.db.keys.char
	local sv = ns.db.sv
	if type(currentKey) ~= "string" or type(sv) ~= "table" then
		return
	end
	local realmClient = currentKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil
	local profilesInUse = { [ns.db.keys.profile or ""] = true }
	for characterKey, profileName in pairs(sv.profileKeys or {}) do
		if not IsOtherClientKey(characterKey, realmClient) then
			profilesInUse[profileName] = true
		end
	end
	PruneSavedTable(sv, realmClient, profilesInUse)
	for _, namespace in pairs(sv.namespaces or {}) do
		if type(namespace) == "table" then
			PruneSavedTable(namespace, realmClient, profilesInUse)
		end
	end
end

--------------------------------------------------------------------------------
-- Migrations
--------------------------------------------------------------------------------

--[[
    Come & Get It's settings moved from each character's profile to the
    account. The first character to log in carries its saved values over, and
    the old copies leave every profile in the same run.
]]
local COME_AND_GET_IT_KEYS = { "comeAndGetIt", "comeAndGetItOutput" } -- MIGRATION (remove after 2026-12-13)

-- MIGRATION (remove after 2026-12-13)
local function MigrateComeAndGetItScope()
	local profiles = ns.db.sv and ns.db.sv.profiles
	if type(profiles) ~= "table" then
		return
	end
	local current = profiles[ns.db.keys.profile]
	for _, key in ipairs(COME_AND_GET_IT_KEYS) do
		if type(current) == "table" and current[key] ~= nil and rawget(ns.db.global, key) == nil then
			ns.db.global[key] = current[key]
		end
		for _, profile in pairs(profiles) do
			if type(profile) == "table" then
				profile[key] = nil -- MIGRATION (remove after 2026-12-13)
			end
		end
	end
end

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Come & Get It is now part of Tracking Eye. Handover-Kit keeps a copy of its
    saved settings, fills this account in from it once, and turns it off for
    every character. Every Come & Get It setting is account-wide here, so no
    profile step; its welcome-line switch is not carried over.
]]
local COME_AND_GET_IT_DEFAULTS = { profile = { defaultOutput = "channel1" } } -- Come & Get It's own default

local function IsOutputChannel(key)
	for _, channel in ipairs(ns.OUTPUT_CHANNELS) do
		if channel.key == key then
			return true
		end
	end
	return false
end

local function TakeOverComeAndGetIt()
	ns.HandoverKit.TakeOver({
		folder = "ComeAndGetIt",
		title = "Come & Get It",
		savedVariables = "ComeAndGetItDB",
		db = ns.db,
		defaults = COME_AND_GET_IT_DEFAULTS,
		applyAccount = function(data)
			ns.db.global.comeAndGetIt = true -- the player was running it
			-- Come & Get It shared one "Default" profile; found the way the kit finds it.
			local profileKeys = data.profileKeys
			local oldProfileName = type(profileKeys) == "table" and profileKeys[ns.db.keys.char] or "Default"
			local profile = type(data.profiles) == "table" and data.profiles[oldProfileName]
			local output = type(profile) == "table" and profile.defaultOutput
			if IsOutputChannel(output) then
				ns.db.global.comeAndGetItOutput = output
			end
		end,
	})
end

--------------------------------------------------------------------------------
-- Event Handling
--------------------------------------------------------------------------------

eventFrame:SetScript("OnEvent", function(_, event, arg1, ...)
	if ns.diagnostics and ns.diagnostics.logging then
		ns:LogEvent(event, arg1, ...)
	end

	if event == "ADDON_LOADED" and arg1 == ADDON_NAME then
		--[[
                The third AceDB:New argument is omitted, so there is no shared
                "Default" profile: each character lands on its own profile keyed by
                the character. Per-character tracking state (the selected ability, the
                farm cycle) lives in ns.db.profile; account-wide layout, presentation and
                Come & Get It live in ns.db.global, which is profile-independent.
            ]]
		ns.db = LibStub("AceDB-3.0"):New(ns.SAVED_VARIABLES_NAME, ns.DATABASE_DEFAULTS)
		PruneOtherClientCharacters()
		if ns.HandoverKit then
			TakeOverComeAndGetIt()
		end
		MigrateComeAndGetItScope() -- MIGRATION (remove after 2026-12-13)

		for _, message in ipairs({ "OnProfileChanged", "OnProfileCopied", "OnProfileReset" }) do
			ns.db.RegisterCallback(ns, message, "ApplyProfile")
		end

		--[[
                Registered here rather than at PLAYER_LOGIN: the Profiles builder
                reads ns.db, so registration has to follow AceDB:New, and file-scope
                registration would crash on load.
            ]]
		if ns.RegisterOptionsPanels then
			ns.RegisterOptionsPanels()
		end

		-- Deliberately no lastCastSpell seed here: it is runtime-only (see ns.SetLastCast).

		if ns.CreateFreeFrame then
			ns.CreateFreeFrame()
		end
		ns.UpdateIcon()
	elseif event == "PLAYER_LOGIN" then
		if ns.InitMinimap then
			ns.InitMinimap()
		end
		if ns.InitFarmMode then
			ns.InitFarmMode()
		end
		ns.UpdateIcon()
		ns.PollUntilTrackingReady()
		PrintWelcome()
	elseif event == "UNIT_SPELLCAST_SUCCEEDED" and arg1 == "player" then
		local spellId = select(2, ...)
		if ns.TRACKING_SET[spellId] then
			ns.SetLastCast(spellId)
			--[[
                The server has confirmed the cast, which is when its audio fires.
                Lets the cycle sound mute lift as soon as the sound has been
                swallowed rather than waiting out its full backstop window.
            ]]
			if ns.NotifyTrackingCastSucceeded then
				ns.NotifyTrackingCastSucceeded()
			end
			ns.UpdateIcon()
		end
	elseif event == "PLAYER_LOGOUT" then
		--[[
                Final position save before WoW serializes SavedVariables.
                OnDragStop already writes freePos after every drag, but
                logging out here guarantees we capture the live position
                even if something (e.g., another add-on nudging the
                frame, a SetClampedToScreen rebound) shifted it after
                the last drag.
            ]]
		if ns.SaveFreeFramePosition then
			ns.SaveFreeFramePosition()
		end
		--[[
                Sound_EnableSFX survives the session, but the timer that would
                restore it does not — /reload and logout both land here, so an
                in-flight cycle mute has to be put back now or the player keeps
                sound effects switched off with nothing to connect it to.
            ]]
		if ns.RestoreCycleSoundNow then
			ns.RestoreCycleSoundNow()
		end
	elseif event == "PLAYER_DEAD" then
		ns.OnPlayerDead()
	elseif event == "PLAYER_UNGHOST" or event == "PLAYER_ALIVE" then
		ns.OnPlayerAlive()
	elseif event == "PLAYER_STARTED_MOVING" then
		if ns.OnPlayerStartedMoving then
			ns.OnPlayerStartedMoving()
		end
	elseif event == "PLAYER_EQUIPMENT_CHANGED" then
		-- Only the main hand matters: a fishing pole there changes what Persistent Tracking keeps up.
		if arg1 == INVSLOT_MAINHAND then
			if ns.InvalidateFarmCache then
				ns.InvalidateFarmCache()
			end
			ns.UpdateIcon()
			ns.ScheduleEventRecast(1.5)
		end
	elseif event == "PLAYER_TARGET_CHANGED" then
		if ns.OnPlayerTargetChanged then
			ns.OnPlayerTargetChanged()
		end
	elseif event == "LOOT_OPENED" then
		ns.state.lootWindowOpen = true
	elseif event == "LOOT_CLOSED" then
		ns.state.lootWindowOpen = false
	elseif event == "UI_ERROR_MESSAGE" then
		-- Every red error fires this; Come & Get It gates before it matches, so a miss costs no string work.
		if ns.OnUIErrorMessage then
			ns.OnUIErrorMessage(arg1, ...)
		end
	elseif event == "UPDATE_BINDINGS" then
		-- The General panel shows the bound key, and the player changes it in the game's own list.
		ns.RefreshSettings()
	elseif event == "GET_ITEM_INFO_RECEIVED" then
		-- Fires for every item the client loads; Come & Get It's handler ignores it unless its sample herb is loading.
		if ns.OnItemInfoReceived then
			ns.OnItemInfoReceived(arg1)
		end
	elseif event == "PLAYER_UPDATE_RESTING" then
		--[[
                Resting flipped (entered/left a city or inn). Re-run the farm
                evaluation immediately instead of waiting up to a full ticker
                interval: on entering it stops right away, on leaving it resumes
                right away. Note this reacts the instant the CLIENT reports
                resting — that flag can itself lag zone entry by several seconds,
                and that latency is the game's, not the ticker's. Killing it
                outright would need map-ID city detection, which the current
                design deliberately avoids (see README-Technical → Restricted
                Zones).
            ]]
		-- A hunt never outlives entering a town or an inn.
		if IsResting() and ns.EndHunt then
			ns.EndHunt(true)
		end
		if ns.RunFarmLogic then
			ns.RunFarmLogic()
		end
	elseif
		event == "MINIMAP_UPDATE_TRACKING"
		or event == "PLAYER_ENTERING_WORLD"
		or event == "ZONE_CHANGED_NEW_AREA"
		or event == "UPDATE_SHAPESHIFT_FORM"
		or event == "SPELLS_CHANGED"
	then
		ns.UpdateIcon()

		if event == "PLAYER_ENTERING_WORLD" then
			ns.StartLoginGrace()
		end

		--[[
                A hunt never outlives a move into a resting area; it carries
                into an instance. Checked after enteredWorldAt is anchored, so
                the recast that brings the Persistent Tracking Ability back
                honors the grace window.
            ]]
		if
			(event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA")
			and ns.EndHunt
			and not ns.IsOutInTheWorld()
		then
			ns.EndHunt(true)
		end

		if event == "SPELLS_CHANGED" or event == "PLAYER_ENTERING_WORLD" then
			if ns.ApplyMinimapButton then
				ns:ApplyMinimapButton()
			end
			if ns.InvalidateFarmCache then
				ns.InvalidateFarmCache()
			end
			-- New spell data may have arrived; let the texture lookup rebuild once.
			if ns.InvalidateTextureCache then
				ns.InvalidateTextureCache()
			end
		end

		if event == "UPDATE_SHAPESHIFT_FORM" then
			-- Delay so the shapeshift GCD expires before we attempt to cast.
			ns.ScheduleEventRecast(1.5)
		end

		if event == "MINIMAP_UPDATE_TRACKING" then
			--[[
                    Catch the mirror the instant it flushes so an external
                    cancel updates the icon without waiting for the next
                    unrelated event. The UpdateIcon() at the top of this branch
                    handles the case where the mirror was already fresh.
                ]]
			ns.FlushIconAfterTrackingChange()

			--[[
                    Tracking state changed outside the add-on — including
                    the user cancelling it. This is the "excuse" the
                    persistent recast needs. Delayed so the event burst
                    settles; the function's own grace window and debounce
                    make it safe to call from here (our own successful
                    cast also fires this event).
                ]]
			ns.ScheduleEventRecast(2)
		end
	end
end)

--[[
    Single source of truth for the events the dispatcher registers. The
    Diagnostics panel's Event Registration check reads this same list
    (ns.EVENT_NAMES) so it can never drift from what the add-on actually uses.
]]
ns.EVENT_NAMES = {
	"ADDON_LOADED",
	"PLAYER_LOGIN",
	"UNIT_SPELLCAST_SUCCEEDED",
	"MINIMAP_UPDATE_TRACKING",
	"PLAYER_ENTERING_WORLD",
	"ZONE_CHANGED_NEW_AREA",
	"UPDATE_SHAPESHIFT_FORM",
	"SPELLS_CHANGED",
	"PLAYER_DEAD",
	"PLAYER_UNGHOST",
	"PLAYER_ALIVE",
	"PLAYER_STARTED_MOVING",
	"PLAYER_EQUIPMENT_CHANGED",
	"PLAYER_UPDATE_RESTING",
	"PLAYER_LOGOUT",
	"LOOT_OPENED",
	"LOOT_CLOSED",
	"PLAYER_TARGET_CHANGED",
	"UI_ERROR_MESSAGE",
	"UPDATE_BINDINGS",
	"GET_ITEM_INFO_RECEIVED",
}

-- Unit-filtered events: register scoped to the player so the dispatcher isn't woken for other units' casts.
local UNIT_FILTERED_EVENTS = {
	UNIT_SPELLCAST_SUCCEEDED = "player",
}

for _, eventName in ipairs(ns.EVENT_NAMES) do
	local unit = UNIT_FILTERED_EVENTS[eventName]
	if unit then
		eventFrame:RegisterUnitEvent(eventName, unit)
	else
		eventFrame:RegisterEvent(eventName)
	end
end
