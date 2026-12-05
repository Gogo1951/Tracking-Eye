local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Slash Command
--------------------------------------------------------------------------------

SLASH_TRACKINGEYE1 = "/te"
SlashCmdList["TRACKINGEYE"] = function()
	ns:OpenOptionsPanel()
end

--------------------------------------------------------------------------------
-- Registration
--------------------------------------------------------------------------------

--[[
    Registration is deferred to ns.RegisterOptionsPanels, called once from
    Features/Core.lua after AceDB creates ns.db: the Profiles panel's tree label
    is read from the stock AceDBOptions-3.0 table, which needs the database.

    One panel per feature directly under the root, in the root panel's Features
    order (ns.FEATURES), registered in tree order through Kit.RegisterPanel:

      Tracking Eye    (welcome, mini-map, Features, Key Bindings, /Commands)
        Persistent Tracking
        Farm Mode               Abilities
        Target Tracking
        Come & Get It
        Free Placement Mode
        Profiles, Feedback & Support, Diagnostic Tools

    Options-Kit keeps each panel's frame and category ID, so ns:OpenOptionsPanel
    opens any panel by its registry key and ns.IsOptionsPanelOpen (which pauses
    Farm Mode while a panel is on screen) checks them all.
]]
function ns.RegisterOptionsPanels()
	Kit.RegisterPanel("General", ns.BuildGeneralOptions, L["ADDON_TITLE"])

	Kit.RegisterPanel("PersistentTracking", ns.BuildPersistentTrackingOptions, L["PERSISTENT_TRACKING"])
	Kit.RegisterPanel("FarmMode", ns.BuildFarmModeOptions, L["TAB_FARM_MODE"])
	Kit.RegisterPanel("FarmAbilities", ns.BuildFarmAbilitiesOptions, L["TAB_FARM_ABILITIES"], "FarmMode")
	Kit.RegisterPanel("TargetTracking", ns.BuildTargetTrackingOptions, L["TARGET_TRACKING"])
	Kit.RegisterPanel("ComeAndGetIt", ns.BuildComeAndGetItOptions, L["TAB_COME_AND_GET_IT"])
	Kit.RegisterPanel("FreePlacement", ns.BuildFreePlacementOptions, L["PLACEMENT_MODE"])

	--[[
        Profiles panel: the stock AceDBOptions-3.0 table, unmodified. Its display
        name comes already-localized from AceDBOptions, read off the built table
        so we neither hardcode it nor add a locale key for a stock widget.
    ]]
	Kit.RegisterPanel("Profiles", ns.BuildProfilesOptions, ns.BuildProfilesOptions().name)

	Kit.RegisterPanel("FeedbackSupport", ns.BuildFeedbackSupportOptions, L["OPTIONS_FEEDBACK"])

	--[[
        Diagnostic Tools last so it sits at the bottom of the tree. Its display
        name is a plain English string, never a locale key.
    ]]
	Kit.RegisterPanel("Diagnostics", ns.BuildDiagnosticsOptions, ns.DiagnosticsStrings.TAB)
end
