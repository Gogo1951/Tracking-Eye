local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Feedback & Support Panel
--------------------------------------------------------------------------------

local PARAGRAPHS = {
	"OPTIONS_LEVEL_UP_INTRO",
	"OPTIONS_LEVEL_UP_WAYS",
	"OPTIONS_LEVEL_UP_FEEDBACK",
	"OPTIONS_LEVEL_UP_FRIEND",
	"OPTIONS_LEVEL_UP_CURSEFORGE",
	"OPTIONS_LEVEL_UP_GITHUB",
	"OPTIONS_LEVEL_UP_THANKS",
}

-- { captionKey, linkKey }, in display order
local LINKS = {
	{ "OPTIONS_DISCORD", "DISCORD" },
	{ "OPTIONS_CURSEFORGE", "CURSEFORGE" },
	{ "OPTIONS_WAGO", "WAGO" },
	{ "OPTIONS_GITHUB", "GITHUB" },
}

function ns.BuildFeedbackSupportOptions()
	local args = {}
	local order = 1

	for index, key in ipairs(PARAGRAPHS) do
		if index > 1 then
			args["spaceParagraph" .. index] = Kit.Spacer(order)
			order = order + 1
		end
		args["descParagraph" .. index] = Kit.Desc(L[key], order)
		order = order + 1
	end

	args.spaceLinks0 = Kit.Spacer(order)
	args.headerLinks = Kit.Header(L["OPTIONS_FEEDBACK_LINKS_HEADER"], order + 1)
	args.spaceLinks1 = Kit.Spacer(order + 2)
	order = order + 3

	for index, link in ipairs(LINKS) do
		local captionKey, linkKey = link[1], link[2]
		if index > 1 then
			args["spaceLink" .. index] = Kit.Spacer(order)
			order = order + 1
		end
		args["link" .. linkKey] = Kit.LinkRow(order, L[captionKey], ns.LINKS[linkKey])
		order = order + 1
	end

	args.spaceCopyLink = Kit.Spacer(order)
	args.descCopyLink = Kit.Desc(Kit.Color("HELP", L["OPTIONS_COPY_LINK"]), order + 1)

	args.spaceVersion = {
		type = "description",
		name = " ",
		width = "full",
		order = 998,
	}
	args.versionLine = Kit.Desc(Kit.Color("INFO", L["OPTIONS_VERSION"]:format(ns.Version)), 999)

	return {
		name = L["OPTIONS_LEVEL_UP_TITLE"],
		type = "group",
		args = args,
	}
end
