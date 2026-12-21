--[[
    Offline tests for the Diagnostics event log's noise filter (Build Reference →
    Event Log Noise) and for PruneOtherClientCharacters. Dev-only: never listed in a TOC, and kept out of the release
    by .pkgmeta. Run from the add-on root with Lua 5.1, the version WoW embeds:
    lua5.1 Tests/Run.lua
]]

local LOCKED_ID = 1
local UNCORRELATED_ID = 2
local HERB_ID = 3
local SAMPLE_HERB_ID = 765
local OTHER_ITEM_ID = 2589

local MESSAGE_NAMES = {
	[LOCKED_ID] = "ERR_ITEM_LOCKED",
	[UNCORRELATED_ID] = "ERR_ABILITY_COOLDOWN",
	[HERB_ID] = "ERR_USE_LOCKED_WITH_SPELL_S",
}

local ns = {
	L = { ADDON_TITLE = "Tracking Eye", MATCH_HERB = "Herbalism", MATCH_MINE = "Mining" },
	OUTPUT_CHANNELS = {},
	ANNOUNCE_COOLDOWN = 5,
	ERROR_STRING_LOCKED_CHEST = "ERR_ITEM_LOCKED",
	SAMPLE_HERB_ITEM_ID = SAMPLE_HERB_ID,
	-- What Diagnostics/Manifests.lua reads as it loads.
	SPELLS = {},
	TRACKING_SPELLS = {},
	MOVEMENT_BUFF_SPELLS = {},
	FARM_ABILITY_CLASSES = {},
	CLASS_STATE_ORDER = {},
}

-- Stubs for the WoW globals these tests reach; everything else falls through to Lua's own globals.
local sandbox = setmetatable({
	LibStub = function()
		return {
			NotifyChange = function() end,
		}
	end,
	C_Item = {},
	C_Map = {},
	C_QuestLog = {},
	C_Spell = {},
	GetTime = function()
		return 0
	end,
	GetGameMessageInfo = function(messageID)
		return MESSAGE_NAMES[messageID]
	end,
}, { __index = _G })

for _, path in ipairs({
	"Features/Come-and-Get-It.lua",
	"Diagnostics/Diagnostics-Kit.lua",
	"Diagnostics/Manifests.lua",
	"Diagnostics/Message-Length-Come-and-Get-It.lua",
}) do
	-- Lua 5.1 has no environment argument to loadfile, so the sandbox is set afterwards.
	local chunk = assert(loadfile(path, "t", sandbox))
	if setfenv then
		setfenv(chunk, sandbox)
	end
	chunk("TrackingEye", ns)
end

local failures = 0

local function Check(name, passed)
	print((passed and "PASS " or "FAIL ") .. name)
	if not passed then
		failures = failures + 1
	end
end

local function LogHas(text)
	for _, entry in ipairs(ns.diagnostics.log) do
		if entry:find(text, 1, true) then
			return true
		end
	end
	return false
end

ns:StartEventLog()
for _ = 1, 50 do
	ns:LogEvent("UI_ERROR_MESSAGE", UNCORRELATED_ID, "Ability is not ready yet.")
end
-- Counters are keyed by event, then id.
local rows, counted = 0, 0
for _, counters in pairs(ns.diagnostics.suppressed) do
	for _, entry in pairs(counters) do
		rows = rows + 1
		counted = counted + entry.count
	end
end
Check("spam collapses to one counted row", #ns.diagnostics.log == 0 and rows == 1 and counted == 50)

ns:StartEventLog()
ns:LogEvent("UI_ERROR_MESSAGE", LOCKED_ID, "Item is locked.")
ns:LogEvent("UI_ERROR_MESSAGE", HERB_ID, "Requires Herbalism")
Check(
	"a correlated id still logs a full line",
	#ns.diagnostics.log == 2
		and LogHas("Item is locked.")
		and LogHas("Requires Herbalism")
		and next(ns.diagnostics.suppressed) == nil
)

ns:StartEventLog()
ns:LogEvent("UI_ERROR_MESSAGE", nil, "No id at all")
Check("an event with no id logs verbatim", #ns.diagnostics.log == 1 and LogHas("No id at all"))

ns:StartEventLog()
for _ = 1, 20 do
	ns:LogEvent("GET_ITEM_INFO_RECEIVED", OTHER_ITEM_ID, true)
end
ns:LogEvent("GET_ITEM_INFO_RECEIVED", SAMPLE_HERB_ID, true)
local itemCounters = ns.diagnostics.suppressed.GET_ITEM_INFO_RECEIVED
Check(
	"item loads are counted, the sample herb logs a full line",
	#ns.diagnostics.log == 1
		and LogHas("GET_ITEM_INFO_RECEIVED(" .. SAMPLE_HERB_ID)
		and itemCounters ~= nil
		and itemCounters[OTHER_ITEM_ID] ~= nil
		and itemCounters[OTHER_ITEM_ID].count == 20
)

--------------------------------------------------------------------------------
-- Other-Client Characters
--------------------------------------------------------------------------------

-- Loads Features/Core.lua against a fake AceDB holding sv, then fires its ADDON_LOADED.
local function LoadCoreWith(currentKey, sv)
	local coreNs = { L = {}, UpdateIcon = function() end }
	local onEvent
	local frame = {
		SetScript = function(_, _, handler)
			onEvent = handler
		end,
		RegisterEvent = function() end,
		RegisterUnitEvent = function() end,
	}
	local db = {
		keys = { char = currentKey, profile = currentKey },
		sv = sv,
		global = {},
		RegisterCallback = function() end,
	}
	local coreSandbox = setmetatable({
		CreateFrame = function()
			return frame
		end,
		C_AddOns = {
			GetAddOnMetadata = function()
				return nil
			end,
		},
		LibStub = function()
			return {
				New = function()
					return db
				end,
			}
		end,
	}, { __index = _G })
	local chunk = assert(loadfile("Features/Core.lua", "t", coreSandbox))
	if setfenv then
		setfenv(chunk, coreSandbox)
	end
	chunk("TrackingEye", coreNs)
	onEvent(frame, "ADDON_LOADED", "TrackingEye")
end

local foreverSv = {
	char = { ["Aero Moon"] = {}, ["Spek - Whitemane"] = {} },
	profileKeys = { ["Aero Moon"] = "Aero Moon", ["Spek - Whitemane"] = "Spek - Whitemane" },
	profiles = { ["Aero Moon"] = {}, ["Spek - Whitemane"] = {}, Default = {} },
}
LoadCoreWith("Aero Moon", foreverSv)
Check(
	"a Forever load drops a realm character",
	foreverSv.char["Spek - Whitemane"] == nil
		and foreverSv.profileKeys["Spek - Whitemane"] == nil
		and foreverSv.profiles["Spek - Whitemane"] == nil
		and foreverSv.profiles.Default ~= nil
		and foreverSv.char["Aero Moon"] ~= nil
)

local realmSv = {
	char = { ["Aero - Whitemane"] = {}, ["Spek Moon"] = {}, ["Katz - Faerlina"] = {} },
	profileKeys = {
		["Aero - Whitemane"] = "Aero - Whitemane",
		["Spek Moon"] = "Spek Moon",
		["Katz - Faerlina"] = "Katz - Faerlina",
	},
	profiles = { ["Aero - Whitemane"] = {}, ["Spek Moon"] = {}, ["Katz - Faerlina"] = {} },
}
LoadCoreWith("Aero - Whitemane", realmSv)
Check(
	"a realm load drops a Forever character and keeps another realm",
	realmSv.char["Spek Moon"] == nil
		and realmSv.profileKeys["Spek Moon"] == nil
		and realmSv.profiles["Spek Moon"] == nil
		and realmSv.char["Katz - Faerlina"] ~= nil
		and realmSv.profiles["Katz - Faerlina"] ~= nil
)

if failures > 0 then
	os.exit(1)
end
