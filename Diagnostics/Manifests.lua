local ADDON_NAME, ns = ...

local L = ns.L
local GetClientHeader = ns.GetDiagnosticClientHeader

--[[
    Everything Diagnostics-Kit (Diagnostics/Diagnostics-Kit.lua) can't know
    about Tracking Eye: the Event Log's filters, the API, name-lookup and data
    manifests, and the Settings tab's own reports. Come & Get It's Message
    Length report is in Message-Length-Come-and-Get-It.lua.
]]

--------------------------------------------------------------------------------
-- Event Log
--------------------------------------------------------------------------------

ns.DIAGNOSTIC_EVENT_EXAMPLES =
	"Best for 'Farm Mode doesn't cycle', 'my tracking didn't come back' or 'Come & Get It did nothing' reports."

--[[
    The two firehoses Tracking Eye registers, each classified per firing by the
    id it carries, through the same check its handler makes, so the filter can't
    drift from the feature. UI_ERROR_MESSAGE fires on every red error, and the
    ones Come & Get It acts on (ns.MatchError) are its signal.
    GET_ITEM_INFO_RECEIVED fires for every item the client loads, and the Come &
    Get It panel's sample herb, which ns.OnItemInfoReceived compares, is its
    signal.
]]
ns.DIAGNOSTIC_MESSAGE_EVENTS = {
	UI_ERROR_MESSAGE = {
		id = 1,
		correlates = function(messageID, text)
			return ns.MatchError(messageID, ns.IsDiagnosticPlain(text) and text or nil) ~= nil
		end,
	},
	GET_ITEM_INFO_RECEIVED = {
		id = 1,
		correlates = function(itemID)
			return itemID == ns.SAMPLE_HERB_ITEM_ID
		end,
	},
}

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

--[[
    Existence and shape checks only: read-only, no side effects, no protected
    calls. One row per API Tracking Eye actually calls or guards, wherever it
    lives -- nothing incidental, and nothing the add-on does not use.

    Every modern/legacy pair the add-on still picks between is listed as both
    halves: the tracking reads README-Notes keeps (GetTrackingTexture,
    CancelTrackingBuff and Blizzard's tracking icon, or the C_Minimap tracking
    list), the mini-map zoom buttons, and the Set Key routes. A FAIL on one half
    is the report working rather than a defect: the pair is what tells a bug
    report which branch that client actually took. Never drop the half that fails
    on the client in front of you -- that is the half carrying the answer. The
    kit adds rows for its own reads and Validate Data's, so neither is here.
]]
ns.DIAGNOSTIC_API_CHECKS = {
	-- { label, testFunction }
	{
		"C_AddOns.GetAddOnMetadata",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnMetadata) == "function"
		end,
	},
	-- Data/Flavor.lua asks it on Vanilla only.
	{
		"C_Seasons.GetActiveSeason",
		function()
			return type(C_Seasons) == "table" and type(C_Seasons.GetActiveSeason) == "function"
		end,
	},
	{
		"Enum.SeasonID.SeasonOfDiscovery",
		function()
			return type(Enum) == "table" and type(Enum.SeasonID) == "table" and Enum.SeasonID.SeasonOfDiscovery ~= nil
		end,
	},
	{
		"C_Minimap.GetNumTrackingTypes",
		function()
			return type(C_Minimap) == "table" and type(C_Minimap.GetNumTrackingTypes) == "function"
		end,
	},
	{
		"C_Minimap.GetTrackingInfo",
		function()
			return type(C_Minimap) == "table" and type(C_Minimap.GetTrackingInfo) == "function"
		end,
	},
	{
		"C_Minimap.SetTracking",
		function()
			return type(C_Minimap) == "table" and type(C_Minimap.SetTracking) == "function"
		end,
	},
	{
		"CastSpellByID",
		function()
			return type(CastSpellByID) == "function"
		end,
	},
	{
		"IsPlayerSpell",
		function()
			return type(IsPlayerSpell) == "function"
		end,
	},
	{
		"C_Spell.GetSpellName",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellName) == "function"
		end,
	},
	{
		"C_Spell.GetSpellTexture",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellTexture) == "function"
		end,
	},
	{
		"C_Spell.GetSpellCooldown",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellCooldown) == "function"
		end,
	},
	{
		"C_UnitAuras.GetBuffDataByIndex",
		function()
			return type(C_UnitAuras) == "table" and type(C_UnitAuras.GetBuffDataByIndex) == "function"
		end,
	},
	{
		"C_Secrets.ShouldAurasBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldAurasBeSecret) == "function"
		end,
	},
	{
		"C_Secrets.ShouldCooldownsBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldCooldownsBeSecret) == "function"
		end,
	},
	{
		"C_Secrets.ShouldUnitSpellCastingBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldUnitSpellCastingBeSecret) == "function"
		end,
	},
	{
		"C_Secrets.ShouldUnitIdentityBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldUnitIdentityBeSecret) == "function"
		end,
	},
	{
		"C_Secrets.ShouldUnitStatsBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldUnitStatsBeSecret) == "function"
		end,
	},
	{
		"UnitCastingInfo",
		function()
			return type(UnitCastingInfo) == "function"
		end,
	},
	{
		"UnitChannelInfo",
		function()
			return type(UnitChannelInfo) == "function"
		end,
	},
	{
		"IsStealthed",
		function()
			return type(IsStealthed) == "function"
		end,
	},
	{
		"IsMounted",
		function()
			return type(IsMounted) == "function"
		end,
	},
	{
		"GetUnitSpeed",
		function()
			return type(GetUnitSpeed) == "function"
		end,
	},
	{
		"GetInventoryItemID",
		function()
			return type(GetInventoryItemID) == "function"
		end,
	},
	{
		"C_Item.GetItemInfoInstant",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfoInstant) == "function"
		end,
	},
	-- ns.IsFishingPoleEquipped compares the main hand's class and subclass against these.
	{
		"Enum.ItemWeaponSubclass.Fishingpole",
		function()
			return type(Enum) == "table"
				and type(Enum.ItemClass) == "table"
				and Enum.ItemClass.Weapon ~= nil
				and type(Enum.ItemWeaponSubclass) == "table"
				and Enum.ItemWeaponSubclass.Fishingpole ~= nil
		end,
	},
	{
		"UnitOnTaxi",
		function()
			return type(UnitOnTaxi) == "function"
		end,
	},
	{
		"UnitAffectingCombat",
		function()
			return type(UnitAffectingCombat) == "function"
		end,
	},
	{
		"UnitIsDeadOrGhost",
		function()
			return type(UnitIsDeadOrGhost) == "function"
		end,
	},
	-- ns.HasAttackableTarget's reads.
	{
		"UnitExists",
		function()
			return type(UnitExists) == "function"
		end,
	},
	{
		"UnitCanAttack",
		function()
			return type(UnitCanAttack) == "function"
		end,
	},
	{
		"UnitIsDead",
		function()
			return type(UnitIsDead) == "function"
		end,
	},
	-- Target Tracking never hunts from an enemy player.
	{
		"UnitIsPlayer",
		function()
			return type(UnitIsPlayer) == "function"
		end,
	},
	{
		"IsInInstance",
		function()
			return type(IsInInstance) == "function"
		end,
	},
	{
		"GetInstanceInfo",
		function()
			return type(GetInstanceInfo) == "function"
		end,
	},
	{
		"IsResting",
		function()
			return type(IsResting) == "function"
		end,
	},
	{
		"InCombatLockdown",
		function()
			return type(InCombatLockdown) == "function"
		end,
	},
	{
		"UnitCreatureType",
		function()
			return type(UnitCreatureType) == "function"
		end,
	},
	{
		"GetCursorInfo",
		function()
			return type(GetCursorInfo) == "function"
		end,
	},
	{
		"GetCVar",
		function()
			return type(GetCVar) == "function"
		end,
	},
	{
		"SetCVar",
		function()
			return type(SetCVar) == "function"
		end,
	},
	{
		"C_Timer.After",
		function()
			return type(C_Timer) == "table" and type(C_Timer.After) == "function"
		end,
	},
	{
		"C_Timer.NewTicker",
		function()
			return type(C_Timer) == "table" and type(C_Timer.NewTicker) == "function"
		end,
	},
	-- Handover-Kit: taking Come & Get It over.
	{
		"C_AddOns.IsAddOnLoaded",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function"
		end,
	},
	{
		"IsAddOnLoaded (legacy)",
		function()
			return type(_G.IsAddOnLoaded) == "function"
		end,
	},
	{
		"C_AddOns.DisableAddOn",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.DisableAddOn) == "function"
		end,
	},
	{
		"DisableAddOn (legacy)",
		function()
			return type(_G.DisableAddOn) == "function"
		end,
	},
	{
		"CreateFrame",
		function()
			return type(CreateFrame) == "function"
		end,
	},
	{
		"UnitName",
		function()
			return type(_G.UnitName) == "function"
		end,
	},
	{
		"GetRealmName",
		function()
			return type(_G.GetRealmName) == "function"
		end,
	},
	{
		"ReloadUI",
		function()
			return type(_G.ReloadUI) == "function"
		end,
	},
	{
		"StaticPopupDialogs",
		function()
			return type(_G.StaticPopupDialogs) == "table"
		end,
	},
	{
		"StaticPopup_Show",
		function()
			return type(_G.StaticPopup_Show) == "function"
		end,
	},
	-- Farm Mode's window sweep and mini-map zoom.
	{
		"UIPanelWindows",
		function()
			return type(UIPanelWindows) == "table"
		end,
	},
	{
		"Minimap.GetZoom",
		function()
			return type(Minimap) == "table" and type(Minimap.GetZoom) == "function"
		end,
	},
	{
		"Minimap.SetZoom",
		function()
			return type(Minimap) == "table" and type(Minimap.SetZoom) == "function"
		end,
	},
	{
		"Minimap.ZoomIn or MinimapZoomIn",
		function()
			return type(Minimap) == "table" and type(Minimap.ZoomIn or MinimapZoomIn) == "table"
		end,
	},
	{
		"Minimap.ZoomOut or MinimapZoomOut",
		function()
			return type(Minimap) == "table" and type(Minimap.ZoomOut or MinimapZoomOut) == "table"
		end,
	},
	-- Come & Get It's detect, compose, and write steps.
	{
		"GetGameMessageInfo",
		function()
			return type(GetGameMessageInfo) == "function"
		end,
	},
	{
		"C_Map.GetBestMapForUnit",
		function()
			return type(C_Map) == "table" and type(C_Map.GetBestMapForUnit) == "function"
		end,
	},
	{
		"C_Map.GetPlayerMapPosition",
		function()
			return type(C_Map) == "table" and type(C_Map.GetPlayerMapPosition) == "function"
		end,
	},
	{
		"C_Map.GetMapInfo",
		function()
			return type(C_Map) == "table" and type(C_Map.GetMapInfo) == "function"
		end,
	},
	{
		"GameTooltip.GetItem",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.GetItem) == "function"
		end,
	},
	{
		"GameTooltip.IsShown",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.IsShown) == "function"
		end,
	},
	-- Farm Mode's tooltip hold (ns.IsTooltipShowing).
	{
		"GameTooltip.IsVisible",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.IsVisible) == "function"
		end,
	},
	{
		"GameTooltipTextLeft1",
		function()
			return type(GameTooltipTextLeft1) == "table"
		end,
	},
	{
		"ChatFrameUtil.OpenChat",
		function()
			return type(ChatFrameUtil) == "table" and type(ChatFrameUtil.OpenChat) == "function"
		end,
	},
	{
		"ChatFrameUtil.GetActiveWindow",
		function()
			return type(ChatFrameUtil) == "table" and type(ChatFrameUtil.GetActiveWindow) == "function"
		end,
	},
	--[[
	    The mini-map menu's reads (Features/Minimap-Menu.lua and Menu-Kit.lua):
	    the cursor position that keeps it open while hovered, the Escape list it
	    joins, and the Shift key the launchers' clicks read. Without the cursor
	    read the menu closes the moment it opens.
	]]
	{
		"GetCursorPosition",
		function()
			return type(GetCursorPosition) == "function"
		end,
	},
	{
		"UISpecialFrames",
		function()
			return type(UISpecialFrames) == "table"
		end,
	},
	{
		"IsShiftKeyDown",
		function()
			return type(IsShiftKeyDown) == "function"
		end,
	},
	{
		"GetTrackingTexture (legacy)",
		function()
			return type(GetTrackingTexture) == "function"
		end,
	},
	{
		"CancelTrackingBuff (legacy)",
		function()
			return type(CancelTrackingBuff) == "function"
		end,
	},
	{
		"Settings.OpenToCategory",
		function()
			return type(Settings) == "table" and type(Settings.OpenToCategory) == "function"
		end,
	},
	{
		"MiniMapTrackingIcon (frame)",
		function()
			return type(MiniMapTrackingIcon) == "table"
		end,
	},
	--[[
	    The icon ns.ApplyBlizzardTrackingHook takes over, and the dropdown button
	    whose presence (TBC Anniversary, MoP Classic) means it leaves the icon alone.
	]]
	{
		"MiniMapTracking (frame)",
		function()
			return type(MiniMapTracking) == "table"
		end,
	},
	{
		"MiniMapTrackingButton (frame)",
		function()
			return type(MiniMapTrackingButton) == "table"
		end,
	},
	--[[
	    The three routes ns:OpenKeyBindings tries for the Set Key button, in its
	    order, each with what it needs: the category id; the Settings panel's
	    category list and its GetAllCategories; the legacy KeyBindingFrame and
	    ShowUIPanel. One route passing whole is enough; the report says which one
	    this client has.
	]]
	{
		"Settings.KEYBINDINGS_CATEGORY_ID",
		function()
			return type(Settings) == "table" and Settings.KEYBINDINGS_CATEGORY_ID ~= nil
		end,
	},
	{
		"SettingsPanel.GetCategoryList",
		function()
			return type(SettingsPanel) == "table" and type(SettingsPanel.GetCategoryList) == "function"
		end,
	},
	{
		"SettingsPanel category list GetAllCategories",
		function()
			if not (type(SettingsPanel) == "table" and type(SettingsPanel.GetCategoryList) == "function") then
				return false
			end
			local ok, list = pcall(SettingsPanel.GetCategoryList, SettingsPanel)
			return ok and type(list) == "table" and type(list.GetAllCategories) == "function"
		end,
	},
	{
		"KeyBindingFrame_LoadUI (legacy)",
		function()
			return type(KeyBindingFrame_LoadUI) == "function" or type(KeyBindingFrame) == "table"
		end,
	},
	{
		"ShowUIPanel (legacy)",
		function()
			return type(ShowUIPanel) == "function"
		end,
	},
	{
		"GetBindingKey",
		function()
			return type(GetBindingKey) == "function"
		end,
	},
	{
		"GetBindingText (guarded)",
		function()
			return type(GetBindingText) == "function"
		end,
	},
	-- The Fishing Pole name in the Persistent Tracking option (ns.GetFishingPoleName).
	{
		"C_Item.GetItemSubClassInfo",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemSubClassInfo) == "function"
		end,
	},
	-- The Come & Get It Example's herb name, and the load request it makes while the herb is uncached.
	{
		"C_Item.GetItemNameByID",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemNameByID) == "function"
		end,
	},
	{
		"C_Item.RequestLoadItemDataByID",
		function()
			return type(C_Item) == "table" and type(C_Item.RequestLoadItemDataByID) == "function"
		end,
	},
	-- The Example's channel tag, and the /1 channel Come & Get It Context names.
	{
		"GetChannelName",
		function()
			return type(GetChannelName) == "function"
		end,
	},
	{
		"ChatTypeInfo (guarded)",
		function()
			return type(ChatTypeInfo) == "table"
		end,
	},
	-- Every class name the options, the menu and the pause reasons show (ns.GetClassNameText).
	{
		"LOCALIZED_CLASS_NAMES_MALE (guarded)",
		function()
			return type(LOCALIZED_CLASS_NAMES_MALE) == "table"
		end,
	},
}

--------------------------------------------------------------------------------
-- Context Probes
--------------------------------------------------------------------------------

--[[
    The probes read feature state through the accessors the features themselves
    call (ns.GetPersistentSpell, ns.GetPlayerStates, ns.GetFarmPauseReason and
    the like), so a report shows the exact values the features act on rather
    than a copy of their logic. Every read that can go secret on WoW Forever
    goes through the feature's own C_Secrets-guarded accessor, never raw.
]]

local function OnOff(value)
	return value and "on" or "off"
end

--[[
    A spell id as id, name and whether this character knows it. A nil name
    means the spell is not in THIS client's database at all, which is a
    different thing from the player not having learned it.
]]
local function SpellLabel(spellId)
	if not spellId then
		return "none"
	end
	local name = C_Spell.GetSpellName(spellId)
	if not name then
		return string.format("%s (not on this client)", tostring(spellId))
	end
	return string.format("%d %s [%s]", spellId, name, IsPlayerSpell(spellId) and "known" or "not known")
end

-- Every check ns.CanCast makes, each with its live value, so a refused automatic cast names its cause.
local function AddCanCastLine(lines, indent)
	lines[#lines + 1] = string.format(
		indent
			.. "CanCast: %s // deadOrGhost=%s onTaxi=%s stealthed=%s casting=%s combat=%s lootWindowOpen=%s cursor=%s",
		tostring(ns.CanCast()),
		tostring(UnitIsDeadOrGhost("player")),
		tostring(UnitOnTaxi("player")),
		tostring(IsStealthed()),
		tostring(ns.IsPlayerCasting()),
		tostring(UnitAffectingCombat("player")),
		tostring(ns.state.lootWindowOpen),
		tostring((GetCursorInfo()))
	)
end

-- Which of WoW Forever's restrictions are in force; a secret read is answered by its guard, not the game.
local function AddSecretsLine(lines, indent)
	lines[#lines + 1] = string.format(
		indent .. "Secret now: auras=%s cooldowns=%s casting=%s targetIdentity=%s stats=%s",
		tostring(C_Secrets.ShouldAurasBeSecret()),
		tostring(C_Secrets.ShouldCooldownsBeSecret()),
		tostring(C_Secrets.ShouldUnitSpellCastingBeSecret("player")),
		tostring(C_Secrets.ShouldUnitIdentityBeSecret("target")),
		tostring(C_Secrets.ShouldUnitStatsBeSecret())
	)
end

local function SecondsSince(time)
	return string.format("%.1fs", GetTime() - (time or 0))
end

--------------------------------------------------------------------------------
-- Player & Spell Context
--------------------------------------------------------------------------------

--[[
    Most "nothing shows up" reports are "the player doesn't know the spell" or
    "the API returned nil." This prints the character and profile, every
    tracking spell this client's data holds with whether it's known (a
    character that knows none gets no mini-map button or free-placement icon at
    all), the forms and movement buffs Farm Mode watches for (the menu hides a
    movement switch whose spell isn't known), and every surface the add-on reads
    to learn what's tracked: Blizzard's
    tracking icon, the legacy mirror, and the C_Minimap list, beside the
    add-on's own bookkeeping. On Classic Era 1.15.x the mirror can lag the real
    tracking state by minutes; a mismatch against lastCastSpell is how that
    shows up. Read-only.
]]
local function BuildPlayerContext()
	local lines = { GetClientHeader(), "" }
	local _, class = UnitClass("player")
	lines[#lines + 1] = string.format("Player: %s level %d", tostring(class), UnitLevel("player") or 0)
	lines[#lines + 1] = "Profile: " .. tostring(ns.db and ns.db:GetCurrentProfile())
	lines[#lines + 1] = string.format("Knows a tracking ability: %s", tostring(ns.HasTrackingAbility()))
	lines[#lines + 1] = ""

	lines[#lines + 1] = "Tracking spells:"
	for _, spellId in ipairs(ns.TRACKING_IDS) do
		local suffix = ns.CAT_FORM_ONLY[spellId] and " (Cat Form only)" or ""
		lines[#lines + 1] = "  " .. SpellLabel(spellId) .. suffix
	end
	lines[#lines + 1] = "Forms and movement buffs:"
	for _, row in ipairs(ns.TRACKING_SPELLS) do
		if not ns.TRACKING_SET[row[1]] then
			lines[#lines + 1] = "  " .. SpellLabel(row[1])
		end
	end
	for _, row in ipairs(ns.MOVEMENT_BUFF_SPELLS) do
		lines[#lines + 1] = "  " .. SpellLabel(row[1])
	end
	lines[#lines + 1] = ""

	lines[#lines + 1] =
		string.format("Active tracking spell (as the add-on reads it): %s", SpellLabel(ns.GetActiveTrackingSpell()))
	if MiniMapTrackingIcon then
		lines[#lines + 1] = string.format(
			"MiniMapTrackingIcon: visible=%s texture=%s",
			tostring(MiniMapTrackingIcon:IsVisible()),
			tostring(MiniMapTrackingIcon:GetTexture())
		)
	else
		lines[#lines + 1] = "MiniMapTrackingIcon: (none on this client)"
	end
	lines[#lines + 1] =
		string.format("GetTrackingTexture: %s", GetTrackingTexture and tostring(GetTrackingTexture()) or "n/a")
	lines[#lines + 1] = string.format(
		"lastCastSpell: %s // mirrorConfirmedCast: %s // last cast attempt: %s ago // icon: %s",
		tostring(ns.state.lastCastSpell),
		tostring(ns.state.mirrorConfirmedCast),
		SecondsSince(ns.state.lastTrackingCastAt),
		tostring(ns.state.currentIcon)
	)

	--[[
	    Every C_Minimap tracking entry, active or not. On WoW Forever this list is
	    the only tracking surface, and the raw rows show which entries are spells,
	    which are town services, and how many can be active at once.
	]]
	lines[#lines + 1] = "C_Minimap tracking entries:"
	local trackingRows = 0
	for index = 1, C_Minimap.GetNumTrackingTypes() do
		local info = C_Minimap.GetTrackingInfo(index)
		if info then
			trackingRows = trackingRows + 1
			lines[#lines + 1] = string.format(
				"  %d %s [%s] type=%s subType=%s spellID=%s",
				index,
				tostring(info.name),
				info.active and "active" or "off",
				tostring(info.type),
				tostring(info.subType),
				tostring(info.spellID)
			)
		end
	end
	if trackingRows == 0 then
		lines[#lines + 1] = "  (none)"
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Persistent Tracking Context
--------------------------------------------------------------------------------

--[[
    Answers "my tracking didn't come back" and "Target Tracking does nothing":
    the ability ns.GetPersistentSpell resolves to and each override it tried
    first, then every check TryRecastPersistent and the post-resurrection recast
    make before casting, in their order, then Target Tracking's gates on the
    current target. Read-only.
]]
local function BuildPersistentContext()
	local lines = { GetClientHeader(), "" }
	local db = (ns.db and ns.db.profile) or {}
	local isCat, isFarming, movementState = ns.GetPlayerStates()
	local _, instanceType = IsInInstance()

	lines[#lines + 1] = string.format(
		"persistentTracking: %s // picked: %s",
		OnOff(db.persistentTracking),
		SpellLabel(db.selectedSpellId)
	)
	lines[#lines + 1] = "Overrides, first match wins:"
	lines[#lines + 1] = string.format(
		"  battlegroundHumanoids=%s // Track Humanoids: %s // instance type: %s",
		OnOff(db.battlegroundHumanoids),
		SpellLabel(ns.SPELLS.HUMANOIDS),
		tostring(instanceType)
	)
	lines[#lines + 1] = string.format(
		"  catFormHumanoids=%s // Druid Track Humanoids: %s // in Cat Form: %s",
		OnOff(db.catFormHumanoids),
		SpellLabel(ns.SPELLS.DRUID_HUMANOIDS),
		tostring(isCat)
	)
	lines[#lines + 1] = string.format(
		"  fishingPoleFish=%s // Find Fish: %s // fishing pole in the main hand: %s",
		OnOff(db.fishingPoleFish),
		SpellLabel(ns.SPELLS.FISH),
		tostring(ns.IsFishingPoleEquipped())
	)
	lines[#lines + 1] = string.format(
		"  Target Tracking hunt: %s // out in the world: %s",
		SpellLabel(ns.state.huntSpellId),
		tostring(ns.IsOutInTheWorld())
	)
	local spellId = ns.GetPersistentSpell()
	lines[#lines + 1] = "Resolves to: " .. SpellLabel(spellId)
	lines[#lines + 1] = ""

	lines[#lines + 1] = "Recast checks, in the order the recast makes them:"
	lines[#lines + 1] = string.format(
		"  Farm Mode cycling instead: %s (movement state: %s)",
		tostring(isFarming),
		tostring(movementState)
	)
	lines[#lines + 1] = string.format(
		"  Cat Form only, outside Cat Form: %s",
		tostring(spellId ~= nil and ns.CAT_FORM_ONLY[spellId] == true and not isCat)
	)
	lines[#lines + 1] = string.format(
		"  since entering the world: %s (the recast waits out a short login grace first)",
		SecondsSince(ns.state.enteredWorldAt)
	)
	lines[#lines + 1] =
		string.format("  already active: %s", tostring(spellId ~= nil and ns.GetActiveTrackingSpell() == spellId))
	lines[#lines + 1] = string.format(
		"  last cast: %s, attempted %s ago (in flight for %ds)",
		tostring(ns.state.lastCastSpell),
		SecondsSince(ns.state.lastTrackingCastAt),
		ns.CAST_IN_FLIGHT_SECONDS
	)
	lines[#lines + 1] = string.format("  moving: %s (a recast waits until you move)", tostring(ns.IsPlayerMoving()))
	local retryPending, eventPending, waitingForMove, resurrectPending, awaitingRes = ns.GetRecastPendingState()
	lines[#lines + 1] = string.format(
		"  waiting: timed retry=%s event recast=%s parked until you move=%s // resurrection recast=%s awaiting resurrection=%s",
		tostring(retryPending),
		tostring(eventPending),
		tostring(waitingForMove),
		tostring(resurrectPending),
		tostring(awaitingRes)
	)
	local onTaxi, restoreAfterLanding = ns.GetFlightRestoreState()
	lines[#lines + 1] = string.format(
		"  flight as last seen: %s // recast on landing: %s",
		tostring(onTaxi),
		tostring(restoreAfterLanding)
	)
	AddCanCastLine(lines, "  ")
	if spellId then
		local start, duration = ns.GetSpellCooldown(spellId)
		lines[#lines + 1] = string.format(
			"  cooldown: start=%s duration=%s (nil while cooldowns are secret)",
			tostring(start),
			tostring(duration)
		)
	end
	AddSecretsLine(lines, "  ")
	lines[#lines + 1] = ""

	-- Target Tracking: what ns.OnPlayerTargetChanged reads, in its order.
	lines[#lines + 1] = string.format(
		"targetTracking: %s // out in the world: %s (onTaxi=%s resting=%s) // in combat: %s",
		OnOff(db.targetTracking),
		tostring(ns.IsOutInTheWorld()),
		tostring(UnitOnTaxi("player")),
		tostring(IsResting()),
		tostring(UnitAffectingCombat("player"))
	)
	lines[#lines + 1] = string.format(
		"held by a farm run without the Persistent Tracking Ability: %s (farmIncludePersistent=%s)",
		tostring(isFarming and not db.farmIncludePersistent),
		OnOff(db.farmIncludePersistent)
	)
	-- The menu shows Target Tracking's block only to a character that knows a hunt ability.
	lines[#lines + 1] = string.format(
		"knows a hunt ability: %s // Toggle Target Tracking key: %s",
		tostring(ns.KnowsHuntAbility()),
		tostring(GetBindingKey("TRACKINGEYE_TOGGLE_TARGET_TRACKING") or "not bound")
	)
	local targetType = "(no target)"
	local creatureTypeId
	if UnitExists("target") then
		local creatureTypeName
		creatureTypeName, creatureTypeId = ns.GetUnitCreatureType("target")
		targetType = string.format("%s (ID %s)", tostring(creatureTypeName), tostring(creatureTypeId))
	end
	lines[#lines + 1] = string.format(
		"target: attackable=%s (exists=%s canAttack=%s dead=%s) player=%s // creature type: %s // resolves to: %s",
		tostring(ns.HasAttackableTarget()),
		tostring(UnitExists("target")),
		tostring(UnitCanAttack("player", "target")),
		tostring(UnitIsDead("target")),
		tostring(UnitIsPlayer("target")),
		targetType,
		SpellLabel(ns.GetCreatureTypeSpell(creatureTypeId))
	)
	local knownCreatureTrackers, creatureTypes = 0, 0
	for candidateTypeId in pairs(ns.CREATURE_TYPE_SPELLS) do
		creatureTypes = creatureTypes + 1
		if ns.GetCreatureTypeSpell(candidateTypeId) then
			knownCreatureTrackers = knownCreatureTrackers + 1
		end
	end
	lines[#lines + 1] =
		string.format("creature types this character can track: %d of %d", knownCreatureTrackers, creatureTypes)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Farm Mode Context
--------------------------------------------------------------------------------

-- Every window on screen that ns.IsBlockingWindowOpen holds for, by frame name: the UIPanelWindows, then the frames it names itself.
local function OpenBlockingWindows()
	local open, seen = {}, {}
	local function Consider(name)
		local frame = _G[name]
		if not seen[name] and type(frame) == "table" and frame.IsShown and frame:IsShown() then
			seen[name] = true
			open[#open + 1] = name
		end
	end
	for name in pairs(UIPanelWindows or {}) do
		Consider(name)
	end
	for _, name in ipairs(ns.GetExtraBlockingFrames()) do
		Consider(name)
	end
	table.sort(open)
	return #open > 0 and table.concat(open, ", ") or "none"
end

--[[
    Answers "Farm Mode doesn't cycle" and "the key does nothing": the master and
    per-state toggles with whether this class owns each state and this flavor
    can detect it, the live movement inputs and the state ns.GetPlayerStates
    makes of them, the pause reason, every hold RunFarmLogic checks in its
    order, each ticked ability and why it is or isn't in the cycle, and the
    cycle as Farm Mode casts it, with the last cast it compares against and any
    cooldown refusing the next. Opening the options panel is itself a hold, so
    a report run from here always shows it. The pause reason is printed as its
    raw locale key, never the translated string: a report pasted from a zhTW
    client has to be readable here. Read-only.
]]
local function BuildFarmContext()
	local lines = { GetClientHeader(), "" }
	local db = (ns.db and ns.db.profile) or {}
	local global = (ns.db and ns.db.global) or {}

	lines[#lines + 1] = string.format(
		"farmMode: %s // interval: %ss // farmIncludePersistent: %s // muteCycleSound: %s (Sound_EnableSFX=%s)",
		OnOff(db.farmMode),
		tostring(db.farmInterval),
		OnOff(db.farmIncludePersistent),
		OnOff(db.muteCycleSound),
		tostring(GetCVar("Sound_EnableSFX"))
	)
	-- The menu shows Farm Mode's block only to a character that knows two or more tracking abilities.
	lines[#lines + 1] = string.format("knows two or more tracking abilities: %s", tostring(ns.KnowsFarmCycle()))
	local mutedValue = ns.GetCycleMutedValue()
	local tickerRunning, farmIndex = ns.GetFarmTickerState()
	lines[#lines + 1] = string.format(
		"cycle mute held: %s // ticker running: %s // cycle position last cast: %s",
		mutedValue ~= nil and string.format("yes, puts back Sound_EnableSFX=%s", tostring(mutedValue)) or "no",
		tostring(tickerRunning),
		tostring(farmIndex)
	)
	-- The menu lists a class's switch only for a character who knows its spell.
	lines[#lines + 1] = "Movement states (toggle // your class // spell known // detectable here):"
	for _, state in ipairs({ "mounted", "travelForms", "cheetah", "pack", "ghostWolf", "foot" }) do
		local owner = ns.MOVEMENT_STATE_CLASS[state]
		lines[#lines + 1] = string.format(
			"  %s: %s // %s // %s // %s",
			state,
			OnOff(db[ns.MOVEMENT_STATE_TOGGLES[state]]),
			owner and tostring(ns.IsPlayerClass(owner)) or "any class",
			owner and tostring(ns.KnowsMovementState(state)) or "none needed",
			tostring(ns.IsMovementStateDetectable(state))
		)
	end
	lines[#lines + 1] = ""

	-- Auras are locked for add-on code while secret (WoW Forever, in combat), so the buff columns say so instead of throwing.
	local hasTravelForm, hasCheetah, hasPack, hasGhostWolf = "secret", "secret", "secret", "secret"
	if not C_Secrets.ShouldAurasBeSecret() then
		hasTravelForm, hasCheetah, hasPack, hasGhostWolf = false, false, false, false
		for i = 1, 40 do
			local aura = C_UnitAuras.GetBuffDataByIndex("player", i)
			if not aura then
				break
			end
			local id = aura.spellId
			if id then
				if ns.FARM_FORMS[id] then
					hasTravelForm = true
				elseif ns.CHEETAH_BUFFS[id] then
					hasCheetah = true
				elseif ns.PACK_BUFFS[id] then
					hasPack = true
				elseif ns.GHOST_WOLF_BUFFS[id] then
					hasGhostWolf = true
				end
			end
		end
	end
	lines[#lines + 1] = string.format(
		"live: mounted=%s onTaxi=%s travelForm=%s cheetah=%s pack=%s ghostWolf=%s",
		tostring(IsMounted()),
		tostring(UnitOnTaxi("player")),
		tostring(hasTravelForm),
		tostring(hasCheetah),
		tostring(hasPack),
		tostring(hasGhostWolf)
	)
	local isCat, isFarming, movementState = ns.GetPlayerStates()
	lines[#lines + 1] = string.format(
		"GetPlayerStates -> isCat=%s isFarming=%s movementState=%s",
		tostring(isCat),
		tostring(isFarming),
		tostring(movementState)
	)
	lines[#lines + 1] = string.format(
		"pause reason (live): %s // cached: %s // state it names: %s",
		tostring(ns.GetFarmPauseReason()),
		tostring(ns.state.farmPauseReason),
		tostring(ns.state.farmPauseState)
	)
	lines[#lines + 1] = ""

	-- RunFarmLogic's holds, in its order.
	lines[#lines + 1] = "Holds, in the order the cycle checks them:"
	lines[#lines + 1] = string.format(
		"  options panel open: %s // held by a window: %s (window open: %s (%s) // farmPauseForWindows: %s)",
		tostring(ns.IsOptionsPanelOpen and ns.IsOptionsPanelOpen()),
		tostring(ns.IsFarmHeldByWindow()),
		tostring(ns.IsBlockingWindowOpen()),
		OpenBlockingWindows(),
		tostring(ns.db and ns.db.profile.farmPauseForWindows)
	)
	-- moving is the boolean, never the raw speed, which can be secret on WoW Forever.
	lines[#lines + 1] = string.format(
		"  attackable target: %s // tooltip shown: %s // own menu: %s // moving: %s",
		tostring(ns.HasAttackableTarget()),
		tostring(ns.IsTooltipShowing()),
		tostring(ns.IsOwnMenuShowing()),
		tostring(ns.IsPlayerMoving())
	)
	local _, _, _, _, _, _, _, instanceMapID = GetInstanceInfo()
	lines[#lines + 1] = string.format(
		"  form-leave restore pending: %s // IsInInstance=%s instanceMapID=%s listed=%s IsResting=%s",
		tostring(ns.state.wasFarming),
		tostring((IsInInstance())),
		tostring(instanceMapID),
		tostring(instanceMapID ~= nil and ns.RESTRICTED_MAP_IDS[instanceMapID] == true),
		tostring(IsResting())
	)
	local profile = ns.db and ns.db.profile or {}
	lines[#lines + 1] = string.format(
		"  farm zone hold: %s // farm cast all-clear: %s",
		tostring(ns.GetFarmZoneHold()),
		tostring(ns.CanFarmCast())
	)
	lines[#lines + 1] = string.format(
		"  Farm Mode pauses (saved; Safety Conditionals shows the opposite): resting=%s dungeons=%s battlegrounds=%s combat=%s stealth=%s standingStill=%s target=%s tooltip=%s",
		tostring(profile.farmPauseResting),
		tostring(profile.farmPauseDungeons),
		tostring(profile.farmPauseBattlegrounds),
		tostring(profile.farmPauseCombat),
		tostring(profile.farmPauseStealth),
		tostring(profile.farmPauseStandingStill),
		tostring(profile.farmPauseTarget),
		tostring(profile.farmPauseTooltip)
	)
	AddCanCastLine(lines, "  ")
	AddSecretsLine(lines, "  ")
	lines[#lines + 1] = ""

	-- Each ticked ability, and why the cycle leaves out any it does.
	lines[#lines + 1] = "Ticked abilities:"
	local ticked = {}
	for id, enabled in pairs(db.farmCycleSpells or {}) do
		if enabled then
			ticked[#ticked + 1] = id
		end
	end
	table.sort(ticked)
	for _, id in ipairs(ticked) do
		local suffix = ""
		if ns.CAT_FORM_ONLY[id] then
			suffix = isCat and " (Cat Form only, in Cat Form)" or " (Cat Form only, LEFT OUT outside Cat Form)"
		end
		lines[#lines + 1] = "  " .. SpellLabel(id) .. suffix
	end
	if #ticked == 0 then
		lines[#lines + 1] = "  (none)"
	end

	lines[#lines + 1] = "Farm cycle (as Farm Mode casts it):"
	local cycle = ns.GetFarmCycle()
	local persistentId = db.farmIncludePersistent and ns.GetPersistentSpell() or nil
	for _, id in ipairs(cycle) do
		local suffix = id == persistentId and " (Persistent Tracking Ability)" or ""
		lines[#lines + 1] = string.format("  %d %s%s", id, C_Spell.GetSpellName(id) or "?", suffix)
	end
	if #cycle == 0 then
		lines[#lines + 1] = string.format("  (empty: %s)", tostring(ns.GetEmptyCycleKind()))
	else
		-- ns.AdvanceFarmCycle steps on from the last position; ns.CastTracking refuses an ability on cooldown, the GCD included.
		local nextId = cycle[(farmIndex % #cycle) + 1]
		local start, duration = ns.GetSpellCooldown(nextId)
		lines[#lines + 1] = string.format(
			"  next: %s // cooldown: start=%s duration=%s (nil while cooldowns are secret)",
			SpellLabel(nextId),
			tostring(start),
			tostring(duration)
		)
	end
	lines[#lines + 1] = string.format(
		"Active now: %s // last cast: %s, attempted %s ago (a cycle of two or more skips the last cast)",
		SpellLabel(ns.GetActiveTrackingSpell()),
		SpellLabel(ns.state.lastCastSpell),
		SecondsSince(ns.state.lastTrackingCastAt)
	)
	lines[#lines + 1] = ""

	lines[#lines + 1] = string.format(
		"Cycle Farm Mode Ability key: %s // Toggle Farm Mode key: %s // farmZoomOut: %s",
		tostring(GetBindingKey("TRACKINGEYE_CYCLE_FARM_ABILITY") or "not bound"),
		tostring(GetBindingKey("TRACKINGEYE_TOGGLE_FARM_MODE") or "not bound"),
		OnOff(global.farmZoomOut)
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Come & Get It Context
--------------------------------------------------------------------------------

--[[
    Live read of the state Come & Get It's UI_ERROR_MESSAGE handler depends on:
    its toggle and channel, the detection config it matches against, every
    check that can stop a callout before or after the match, and the exact
    C_Map chain AnnounceNode walks. An existence check can't prove the map
    calls return a usable mapID and position, so this prints the actual values.
    Text is pipe-escaped so it pastes as plain words. Read-only.
]]
local function BuildComeAndGetItContext()
	local lines = { GetClientHeader(), "" }
	local db = (ns.db and ns.db.global) or {}

	local command
	for _, channel in ipairs(ns.OUTPUT_CHANNELS) do
		if channel.key == db.comeAndGetItOutput then
			command = channel.command
		end
	end
	lines[#lines + 1] = string.format(
		"comeAndGetIt: %s // comeAndGetItOutput: %s -> %s",
		OnOff(db.comeAndGetIt),
		tostring(db.comeAndGetItOutput),
		command or string.format("unknown key, falls back to %s", ns.DEFAULT_OUTPUT_CHANNEL)
	)
	-- The default draft goes to /1, which reaches nobody while the player isn't in a channel numbered 1.
	local channelID, channelName = GetChannelName(1)
	lines[#lines + 1] = string.format(
		"Channel /1: %s",
		(channelID or 0) > 0 and ns.DiagnosticShownText(channelName or "?") or "(not in a channel numbered 1)"
	)
	-- Handover-Kit's takeover of the retired Come & Get It add-on (Features/Core.lua), recorded in global.handover.
	local isAddOnLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded
	local handover = type(db.handover) == "table" and db.handover.ComeAndGetIt or nil
	lines[#lines + 1] = string.format(
		"Come & Get It add-on loaded: %s // ComeAndGetItDB present: %s // settings copied: %s // account settings applied: %s",
		isAddOnLoaded and tostring(isAddOnLoaded("ComeAndGetIt") and true or false) or "n/a",
		tostring(type(_G.ComeAndGetItDB) == "table"),
		tostring(type(handover) == "table" and type(handover.copy) == "table"),
		tostring(type(handover) == "table" and handover.account == true)
	)
	lines[#lines + 1] = string.format(
		"Locked-chest error: %s = %q",
		ns.ERROR_STRING_LOCKED_CHEST,
		tostring(_G[ns.ERROR_STRING_LOCKED_CHEST])
	)
	lines[#lines + 1] = string.format("Herb match string = %q", tostring(L["MATCH_HERB"]))
	lines[#lines + 1] = string.format("Mine match string = %q", tostring(L["MATCH_MINE"]))
	lines[#lines + 1] = ""

	lines[#lines + 1] = string.format("in an instance: %s (true stops callouts)", tostring((IsInInstance())))
	lines[#lines + 1] = string.format("in combat: %s (true stops callouts)", tostring(InCombatLockdown()))
	local sinceCallout = GetTime() - ns.GetLastAnnounceTime()
	lines[#lines + 1] = string.format(
		"since the last callout: %s // cooldown: %ss (%s)",
		ns.GetLastAnnounceTime() > 0 and string.format("%.1fs", sinceCallout) or "none this session",
		tostring(ns.ANNOUNCE_COOLDOWN),
		sinceCallout < ns.ANNOUNCE_COOLDOWN and "callouts suppressed" or "clear"
	)
	lines[#lines + 1] = string.format(
		"chat box already open: %s (a callout never replaces your draft)",
		tostring(ChatFrameUtil.GetActiveWindow() ~= nil)
	)
	local nodeName = GameTooltip:IsShown() and GameTooltipTextLeft1:GetText() or nil
	local itemName, itemLink = GameTooltip:GetItem()
	lines[#lines + 1] = string.format(
		"tooltip shown: %s // first line: %s // shows an item: %s (a bag lockbox, never called out)",
		tostring(GameTooltip:IsShown()),
		ns.IsDiagnosticPlain(nodeName) and (nodeName and ns.DiagnosticShownText(nodeName) or "nil") or "<secret>",
		tostring(itemName ~= nil or itemLink ~= nil)
	)
	lines[#lines + 1] = ""

	local mapID = C_Map.GetBestMapForUnit("player")
	lines[#lines + 1] = string.format("C_Map.GetBestMapForUnit('player') = %s", tostring(mapID))
	if mapID then
		local position = C_Map.GetPlayerMapPosition(mapID, "player")
		if position then
			lines[#lines + 1] = string.format(
				"  position = %.1f, %.1f%s",
				position.x * 100,
				position.y * 100,
				(position.x == 0 and position.y == 0) and " (unresolved, no callout)" or ""
			)
		else
			lines[#lines + 1] = "  position = nil"
		end
		local info = C_Map.GetMapInfo(mapID)
		lines[#lines + 1] = string.format("  zone = %s", info and info.name or "nil")
	end

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Display Context
--------------------------------------------------------------------------------

-- True when Escape's list of frames to close holds the menu (Features/Minimap-Menu.lua).
local function MenuClosesOnEscape()
	local menuName = ADDON_NAME .. "Menu"
	for _, name in ipairs(type(UISpecialFrames) == "table" and UISpecialFrames or {}) do
		if name == menuName then
			return true
		end
	end
	return false
end

--[[
    Answers "the mini-map button is gone / off-screen" and "hovering the button
    shows nothing" reports: screen size, UI scale, the button's saved placement,
    whether its menu loaded and is wired to the button, and the free-placement
    icon that replaces it. Read-only.
]]
local function BuildDisplayContext()
	local lines = { GetClientHeader(), "" }

	local width, height = GetPhysicalScreenSize()
	lines[#lines + 1] = string.format("Physical screen size: %s x %s", tostring(width), tostring(height))
	lines[#lines + 1] = string.format("UIParent scale: %s", tostring(UIParent and UIParent:GetScale()))
	lines[#lines + 1] = string.format("uiScale CVar: %s", tostring(GetCVar("uiScale")))

	lines[#lines + 1] = ""
	local LibDBIcon = LibStub("LibDBIcon-1.0")
	local button = LibDBIcon:GetMinimapButton(ADDON_NAME)
	-- Without the data object, login never registers a button and every repaint returns early.
	lines[#lines + 1] = string.format("Data broker object: %s", ns.ldb and "present" or "MISSING")
	lines[#lines + 1] = string.format("Minimap button created: %s", button and "yes" or "no")
	-- ns:ApplyMinimapButton hides the button and the free-placement icon alike on a character with no tracking ability.
	lines[#lines + 1] = string.format("Knows a tracking ability: %s", tostring(ns.HasTrackingAbility()))
	if button then
		lines[#lines + 1] = string.format(
			"Minimap button shown: %s, visible: %s",
			tostring(button:IsShown() and true or false),
			tostring(button:IsVisible() and true or false)
		)
	end

	local minimap = ns.db and ns.db.global.minimap
	if type(minimap) == "table" then
		lines[#lines + 1] = string.format("Minimap button hidden: %s", tostring(minimap.hide or false))
		lines[#lines + 1] = string.format("Minimap saved angle: %s", tostring(minimap.minimapPos))
	else
		lines[#lines + 1] = "Minimap saved position: (none yet)"
	end

	--[[
	    The menu opens from either launcher's hover through ns.ShowMenu, which
	    returns early until the database is open; a TOC missing the menu's files
	    leaves ns.ShowMenu nil and the hover does nothing.
	]]
	local broker = ns.ldb
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format(
		"Menu loaded: %s, database open: %s",
		type(ns.ShowMenu) == "function" and "yes" or "MISSING",
		ns.db and "yes" or "no"
	)
	lines[#lines + 1] = string.format(
		"Button hover opens menu: %s, click runs menu clicks: %s",
		tostring(type(broker) == "table" and type(broker.OnEnter) == "function"),
		tostring(
			type(broker) == "table" and type(broker.OnClick) == "function" and type(ns.HandleMenuClick) == "function"
		)
	)
	lines[#lines + 1] = string.format(
		"Menu open now: %s, closes on Escape: %s",
		tostring(type(ns.IsMenuShown) == "function" and ns.IsMenuShown() or false),
		tostring(MenuClosesOnEscape())
	)
	-- More Features lists every feature that isn't a block of its own.
	local moreFeatures = 0
	for _, feature in ipairs(ns.FEATURES or {}) do
		if not feature.block then
			moreFeatures = moreFeatures + 1
		end
	end
	lines[#lines + 1] = string.format("More Features rows: %d", moreFeatures)

	--[[
	    Where a dragged position lives, link by link: LibDBIcon's drag handler
	    computes the angle with math.atan2 every frame and writes it into the
	    button's db, which has to be the very table AceDB saves, and the raw
	    SavedVariables value is what the client writes at logout.
	]]
	lines[#lines + 1] = ""
	lines[#lines + 1] = string.format("math.atan2 present: %s", tostring(type(math.atan2) == "function"))
	lines[#lines + 1] = string.format("LibDBIcon-1.0 minor: %s", tostring(LibStub.minors["LibDBIcon-1.0"]))
	if button then
		lines[#lines + 1] = string.format("Button db present: %s", tostring(button.db ~= nil))
		lines[#lines + 1] = string.format(
			"Button db is ns.db.global.minimap: %s",
			tostring(button.db ~= nil and minimap ~= nil and button.db == minimap)
		)
		lines[#lines + 1] = string.format("Button db.minimapPos: %s", tostring(button.db and button.db.minimapPos))
	end
	local saved = _G[ns.SAVED_VARIABLES_NAME]
	local savedGlobal = type(saved) == "table" and saved.global
	local savedMinimap = type(savedGlobal) == "table" and savedGlobal.minimap
	lines[#lines + 1] = string.format(
		"%s.global.minimap.minimapPos: %s",
		ns.SAVED_VARIABLES_NAME,
		tostring(type(savedMinimap) == "table" and savedMinimap.minimapPos or nil)
	)

	-- The free-placement icon, which stands in for the mini-map button while Free Placement Mode is on.
	lines[#lines + 1] = ""
	local global = ns.db and ns.db.global
	lines[#lines + 1] = string.format(
		"freePlacement: %s // freeIconScale: %s // freeIconShape: %s",
		tostring(global and global.freePlacement),
		tostring(global and global.freeIconScale),
		tostring(global and global.freeIconShape)
	)
	if global and type(global.freePos) == "table" then
		lines[#lines + 1] = string.format("freePos: x=%s y=%s", tostring(global.freePos.x), tostring(global.freePos.y))
	else
		lines[#lines + 1] = "freePos: (none)"
	end
	if ns.freeFrame then
		local x, y = ns.freeFrame:GetCenter()
		lines[#lines + 1] = string.format(
			"freeFrame shown: %s // scale: %s // center: %s, %s",
			tostring(ns.freeFrame:IsShown()),
			tostring(ns.freeFrame:GetScale()),
			tostring(x),
			tostring(y)
		)
	else
		lines[#lines + 1] = "freeFrame: (not created)"
	end
	lines[#lines + 1] = string.format(
		"hookBlizzardTracking: %s // Blizzard tracking button to take over: %s // taken over now: %s",
		tostring(global and global.hookBlizzardTracking),
		tostring(ns.HasBlizzardTrackingButton()),
		tostring(ns.IsBlizzardTrackingHooked())
	)
	lines[#lines + 1] = string.format(
		"minimap zoom: %d of %d // farmZoomOut: %s",
		Minimap:GetZoom(),
		Minimap:GetZoomLevels() - 1,
		tostring(global and global.farmZoomOut)
	)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Settings Reports
--------------------------------------------------------------------------------

-- Message-Length-Come-and-Get-It.lua adds the Localization tab's report to the same table.
ns.DIAGNOSTIC_REPORTS_OWN = ns.DIAGNOSTIC_REPORTS_OWN or {}
ns.DIAGNOSTIC_REPORTS_OWN.settings = {
	{
		id = "player",
		title = "Player & Spell Context",
		description = "Shows your character and profile, which tracking, form and movement spells it knows, and what the game says is being tracked right now.",
		build = BuildPlayerContext,
	},
	{
		id = "persistent",
		title = "Persistent Tracking Context",
		description = "Shows the ability Persistent Tracking keeps up and why, every check that can hold its recast, any recast still waiting, where Target Tracking stands on your current target, and its key.",
		build = BuildPersistentContext,
	},
	{
		id = "farm",
		title = "Farm Mode Context",
		description = "Shows Farm Mode's settings, what it sees you doing, why it is paused, whether its timer runs, whether it is holding your sound effects off, the cycle it would cast, and your Farm Mode keys.",
		build = BuildFarmContext,
	},
	{
		id = "cgi",
		title = "Come & Get It Context",
		description = "Shows Come & Get It's settings, whether the old Come & Get It add-on was taken over, what it matches, every check that can stop a callout, and the map position it would announce.",
		build = BuildComeAndGetItContext,
	},
	{
		id = "display",
		title = "Display Context",
		description = "Shows your screen size, UI scale, the mini-map button's saved position, whether its menu can open, the free-placement icon and the mini-map zoom.",
		build = BuildDisplayContext,
	},
}

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

--[[
    Every record Tracking Eye shows or matches by the name this client gives
    it, for the Localization tab's Game Names report. Each row reads the name
    exactly as the features do. The client strings are Blizzard UI labels, so
    each one's id is its own constant name. A spell row exists only where this
    flavor's data has that spell, and a movement state's only where this
    flavor can detect it, so no row reports a spell the flavor never names. A
    row whose name loads late (a spell) adds request, which the report calls
    and polls.
]]
local function UiLabel(constant)
	return {
		constant = constant,
		kind = "uiLabel",
		id = constant,
		lookup = function()
			return _G[constant]
		end,
	}
end

local function RequestSpell(spellId)
	return function()
		C_Spell.RequestLoadSpellData(spellId)
	end
end

local function RequestItem(itemId)
	return function()
		C_Item.RequestLoadItemDataByID(itemId)
	end
end

ns.DIAGNOSTIC_NAME_LOOKUPS = {
	-- { constant, kind, id, lookup, request }
	UiLabel("KEY_BINDINGS"),
	UiLabel("SETTINGS_KEYBINDINGS_LABEL"),
	UiLabel("GAMEMENU_OPTIONS"),
	UiLabel("NOT_BOUND"),
	UiLabel(ns.ERROR_STRING_LOCKED_CHEST),
	{
		constant = "FISHING_POLE",
		kind = "itemSubclass",
		id = "Weapon/Fishingpole",
		lookup = function()
			return ns.GetFishingPoleName()
		end,
	},
}

-- Come & Get It's output channels the client labels itself, and the chat prefix its Example line draws for each.
for _, channel in ipairs(ns.OUTPUT_CHANNELS) do
	if channel.labelGlobal then
		table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, UiLabel(channel.labelGlobal))
	end
	if channel.prefixGlobal then
		table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, UiLabel(channel.prefixGlobal))
	end
end

-- The herb the Come & Get It Example line names, read as the Example reads it.
if ns.SAMPLE_HERB_ITEM_ID then
	local itemId = ns.SAMPLE_HERB_ITEM_ID
	table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, {
		constant = "SAMPLE_HERB_ITEM_ID",
		kind = "item",
		id = itemId,
		lookup = function()
			return C_Item.GetItemNameByID(itemId)
		end,
		request = RequestItem(itemId),
	})
end

-- Every class the options and pause reasons name: the Farm Mode Abilities groups and each movement state's owner.
do
	local seen = {}
	local classes = {}
	for _, entry in ipairs(ns.FARM_ABILITY_CLASSES) do
		classes[#classes + 1] = entry.class
	end
	for _, state in ipairs(ns.CLASS_STATE_ORDER) do
		classes[#classes + 1] = ns.MOVEMENT_STATE_CLASS[state]
	end
	for _, token in ipairs(classes) do
		if not seen[token] then
			seen[token] = true
			table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, {
				constant = "CLASS_" .. token,
				kind = "className",
				id = token,
				lookup = function()
					return ns.GetClassNameText(token)
				end,
			})
		end
	end
end

-- The spells the options and messages name in their own sentences, by their ns.SPELLS key.
local SENTENCE_SPELL_KEYS = { "CAT", "TRAVEL", "AQUATIC", "FLIGHT", "FISH", "HUMANOIDS", "DRUID_HUMANOIDS" }
for _, key in ipairs(SENTENCE_SPELL_KEYS) do
	local spellId = ns.SPELLS[key]
	if spellId then
		table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, {
			constant = "SPELL_" .. key,
			kind = "spell",
			id = spellId,
			lookup = function()
				return ns.GetSpellNameText(spellId)
			end,
			request = RequestSpell(spellId),
		})
	end
end

--[[
    Every other tracking ability, by its ns.SPELLS key: the mini-map menu, the
    Persistent Tracking picker and the Farm Mode Abilities list name each one
    through C_Spell.GetSpellName.
]]
do
	local named = {}
	for _, key in ipairs(SENTENCE_SPELL_KEYS) do
		named[key] = true
	end
	for _, row in ipairs(ns.TRACKING_SPELLS) do
		local spellId, key = row[1], row[2]
		if not named[key] then
			named[key] = true
			table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, {
				constant = "SPELL_" .. key,
				kind = "spell",
				id = spellId,
				lookup = function()
					return C_Spell.GetSpellName(spellId)
				end,
				request = RequestSpell(spellId),
			})
		end
	end
end

-- Each movement state's buff, named through ns.GetMovementStateName, which reads its last data row.
for _, state in ipairs(ns.CLASS_STATE_ORDER) do
	local spellId
	for _, row in ipairs(ns.MOVEMENT_BUFF_SPELLS) do
		if row[2] == state then
			spellId = row[1]
		end
	end
	if spellId then
		table.insert(ns.DIAGNOSTIC_NAME_LOOKUPS, {
			constant = "STATE_" .. state,
			kind = "spell",
			id = spellId,
			lookup = function()
				return ns.GetMovementStateName(state)
			end,
			request = RequestSpell(spellId),
		})
	end
end

--------------------------------------------------------------------------------
-- Validate Data Sources
--------------------------------------------------------------------------------

--[[
    One entry per data file, and one report row per entry on the kit's Data tab.
    Each entry's label is the table-name part of its file name, so
    ns.DataSourceFileName can name the file this client's folder built. Each source names the static table on ns and its kind:
    "spell", "item", or "other" for ids no client API looks up, which print a row
    count instead of rows. Ids are reached through rowId(key, row) over the table's
    pairs. dataColumns carries the shipped row's own values as { header,
    getter(key, row) }, so the export sets what the file says beside what the
    client says. Adding a data file adds an entry here, and the panel and the
    validator pick it up with no second list.
]]
local function KeyIsId(key)
	return key
end

local function RowField(position)
	return function(_, row)
		return type(row) == "table" and row[position] or nil
	end
end

local function RowValue(_, row)
	return row
end

ns.DIAGNOSTIC_DATA_SOURCES = {
	-- { label, sources = { { table, kind, rowId, dataColumns } } }
	{
		label = "Spells",
		sources = {
			{
				table = "TRACKING_SPELLS",
				kind = "spell",
				rowId = RowField(1),
				dataColumns = {
					{ "DATA_KEY", RowField(2) },
					{ "DATA_SOURCE", RowField(3) },
				},
			},
			{
				table = "MOVEMENT_BUFF_SPELLS",
				kind = "spell",
				rowId = RowField(1),
				dataColumns = { { "DATA_STATE", RowField(2) } },
			},
			{
				table = "FARM_CYCLE_DEFAULTS",
				kind = "spell",
				rowId = KeyIsId,
				dataColumns = { { "DATA_DEFAULT", RowValue } },
			},
			{ table = "CREATURE_TYPE_DATA", kind = "other" },
		},
	},
	{
		label = "Zones",
		sources = {
			{ table = "RESTRICTED_MAP_IDS", kind = "other" },
		},
	},
	-- One constant, not a table: the validator reads it as one row keyed by its own name.
	{
		label = "Game-IDs",
		sources = {
			{
				table = "SAMPLE_HERB_ITEM_ID",
				kind = "item",
				rowId = RowValue,
				dataColumns = { { "DATA_CONSTANT", KeyIsId } },
			},
		},
	},
}
