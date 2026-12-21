local _, ns = ...

--------------------------------------------------------------------------------
-- Message Length
--------------------------------------------------------------------------------

-- The callouts Come & Get It drafts (Features/Come-and-Get-It.lua), by locale key.
local CALLOUT_KEYS = {
	"MSG_FORMAT_HERB",
	"MSG_FORMAT_MINE",
	"MSG_FORMAT_LOCKED",
}

-- Past every map id any supported client ships; an id with no map answers nil.
local MAP_ID_SCAN_LIMIT = 5000

-- The widest coordinate the callout can print, as Come & Get It formats it.
local WIDEST_COORDINATE = "100"

--[[
    The longest name any map on this client carries, in bytes, and its id. The
    callout names whichever map C_Map.GetBestMapForUnit picks, so any of them
    can be the one.
]]
local function LongestMapName()
	local longest, longestID = "", nil
	for mapID = 1, MAP_ID_SCAN_LIMIT do
		local ok, info = pcall(C_Map.GetMapInfo, mapID)
		local name = ok and type(info) == "table" and info.name
		if type(name) == "string" and #name > #longest then
			longest, longestID = name, mapID
		end
	end
	return longestID, longest
end

--[[
    Each callout built through ns:BuildAnnounceMessage with the longest map name
    and the widest coordinates, and an empty node name, since the node's name
    comes off the game's tooltip rather than the add-on's data. Prints its byte
    length against the chat limit and the bytes left for the node's name; OVER
    when the callout is past the limit before any node is named. Builds strings
    only: nothing is sent and no chat box opens.
]]
local function BuildMessageLength()
	local lines = { ns.GetDiagnosticClientHeader(), "" }
	local mapID, mapName = LongestMapName()
	if mapID then
		lines[#lines + 1] = string.format("Longest map name: %s (map %d, %d bytes)", mapName, mapID, #mapName)
	else
		lines[#lines + 1] =
			"No map names on this client: C_Map.GetMapInfo answered nothing, so no zone is counted below."
	end
	lines[#lines + 1] = string.format("Chat limit: %d bytes", ns.CHAT_MESSAGE_MAX_LENGTH)
	lines[#lines + 1] = ""
	for _, key in ipairs(CALLOUT_KEYS) do
		local message = ns:BuildAnnounceMessage(key, "", WIDEST_COORDINATE, WIDEST_COORDINATE, mapName)
		if not message then
			lines[#lines + 1] = string.format("[NIL] %s: no such locale string", key)
		else
			local room = ns.CHAT_MESSAGE_MAX_LENGTH - #message
			lines[#lines + 1] = string.format(
				"[%s] %s: %d bytes before the node's name, %d left for it",
				room < 0 and "OVER" or "OK",
				key,
				#message,
				math.max(room, 0)
			)
			lines[#lines + 1] = "    " .. ns.DiagnosticShownText(message)
		end
	end
	return table.concat(lines, "\n")
end

ns.DIAGNOSTIC_REPORTS_OWN = ns.DIAGNOSTIC_REPORTS_OWN or {}
ns.DIAGNOSTIC_REPORTS_OWN.localization = {
	{
		id = "messages",
		title = "Message Length",
		description = "Builds each Come & Get It callout with the longest zone name your client has, and shows its length against the chat limit and the room left for the node's name. Nothing is sent.",
		build = BuildMessageLength,
		count = { "OVER", ns.DiagnosticsStrings.MESSAGES_ALL_FIT, ns.DiagnosticsStrings.MESSAGES_SOME_OVER },
	},
}
