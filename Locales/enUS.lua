local L = LibStub("AceLocale-3.0"):NewLocale("TrackingEye", "enUS", true)
if not L then
	return
end

L["ADDON_TITLE"] = "Tracking Eye" -- Full Name
L["ADDON_SHORT_NAME"] = "Tracking Eye" -- Short Name

--------------------------------------------------------------------------------
-- Printed Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Version %s. Settings (including the option to disable this message) are under Options > AddOns > Tracking Eye. Enjoying this add-on? Tell a friend, Favorite it on CurseForge, or Star it on GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "As a safety precaution, the Options Interface cannot be opened during combat."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "As a safety precaution, the key binding list cannot be opened during combat."
L["KEY_BINDINGS_LOCATION"] = "Open the game menu, then %s, then %s, and find the Tracking Eye section."

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Handover-Kit's popups. {old} is Come & Get It, {new} is Tracking Eye and
    {keys} is Ctrl+C or Cmd+C; keep each {word} as written, in any order.
]]

L["HANDOVER_TAKEN_OVER"] = "{old} is now a part of {new}. All your settings migrated over, and {old} has been disabled."
L["HANDOVER_DISABLED_AGAIN"] = "{old} is now a part of {new}, so it has been disabled again."
L["HANDOVER_RELOAD"] = "Reload now to finish?"
L["HANDOVER_RELOAD_NOW"] = "Reload Now"
L["HANDOVER_LATER"] = "Later"
L["HANDOVER_INSTALL"] = "{old} is now a part of {new}. Install {new} to keep getting updates."
L["HANDOVER_COPY_HINT"] = "Press {keys} to copy the link."
L["HANDOVER_OKAY"] = "Okay"

--------------------------------------------------------------------------------
-- Feature Names
--------------------------------------------------------------------------------

L["PERSISTENT_TRACKING"] = "Persistent Tracking"
L["TARGET_TRACKING"] = "Automatic Target Tracking"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["FARM_STATUS"] = "Farm Mode Status"
L["FARM_STATUS_ACTIVE"] = "Active"
L["FARM_STATUS_PAUSED"] = "Paused"
L["MENU_TRACKING_NOW"] = "Tracking Now"
L["MENU_TRACKING_NONE"] = "Nothing"
L["MENU_CYCLE_EVERY"] = "Every %s Seconds"

L["FARM_PAUSED_DEAD"] = "Dead."
L["FARM_PAUSED_TAXI"] = "On a flight path."
L["FARM_PAUSED_INSTANCE"] = "Inside an instance."
L["FARM_PAUSED_RESTING"] = "In a town or inn."
L["FARM_PAUSED_NO_ABILITIES"] = "No Farm Mode Abilities are ticked."
L["FARM_PAUSED_NOT_LEARNED"] = "You don't know any of your ticked Farm Mode Abilities."
L["FARM_PAUSED_CAT_FORM_NAMED"] = "%s tracking only cycles in %s."
L["FARM_PAUSED_NO_STATES"] = "No Movement Conditionals are ticked."
L["FARM_PAUSED_NOT_MOUNTED"] = "Not mounted."
L["FARM_PAUSED_NOT_TRAVEL"] = "Not in a travel form."
L["FARM_PAUSED_NOT_ASPECT_NAMED"] = "Not using %s."
L["FARM_PAUSED_NOT_GHOST_WOLF_NAMED"] = "Not in %s."
L["FARM_PAUSED_NOT_MOUNTED_TRAVEL"] = "Not mounted or in a travel form."
L["FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED"] = "Not mounted or using %s."
L["FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED"] = "Not mounted or in %s."
L["FARM_PAUSED_MOUNTED_OFF"] = "Farm Mode is not set to run while mounted."
L["FARM_PAUSED_TRAVEL_OFF"] = "Farm Mode is not set to run in travel forms."
L["FARM_PAUSED_ASPECT_OFF_NAMED"] = "Farm Mode is not set to run under %s."
L["FARM_PAUSED_GHOST_WOLF_OFF_NAMED"] = "Farm Mode is not set to run in %s."
L["FARM_PAUSED_COMBAT"] = "In combat."
L["FARM_PAUSED_CASTING"] = "Casting."
L["FARM_PAUSED_STEALTHED"] = "Stealthed."
L["FARM_PAUSED_LOOTING"] = "The loot window is open."
L["FARM_PAUSED_CURSOR"] = "Something is on your cursor."
L["FARM_PAUSED_OPTIONS"] = "The Options Interface is open."
L["FARM_PAUSED_WINDOW"] = "A window is open."
L["FARM_PAUSED_TOOLTIP"] = "Reading a tooltip."
L["FARM_PAUSED_TARGET"] = "Targeting something you can attack."
L["FARM_PAUSED_STANDING_STILL"] = "Standing still."

L["CLEAR_TRACKING"] = "Clear Tracking"

L["MENU_ON"] = "On"
L["MENU_OFF"] = "Off"
L["MENU_PERSISTENT_DESCRIPTION"] = "Brings your tracking back after you die, shapeshift, or zone."
L["MENU_FARM_DESCRIPTION"] = "Cycles your tracking abilities as you travel."
L["MENU_FARM_PAUSED_REASON"] = "Paused Reason: %s"
L["MENU_TARGET_DESCRIPTION"] = "Tracks whatever kind of creature you target."
L["MENU_TARGET_NOTE"] = "May not work in all instances."
L["MENU_TOGGLE"] = "Toggle"
L["MENU_CLICK_RIGHT"] = "Right-Click"
L["MENU_MORE_FEATURES"] = "More Features"
L["MENU_MORE"] = "%d more"
L["MENU_FEATURE_COUNT_ON"] = "%d On"
L["MENU_FEATURE_COUNT_OFF"] = "%d Off"

L["MENU_OPTIONS"] = "Tracking Eye Options"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_CYCLE_FARM_ABILITY"] = "Cycle Farm Mode Ability"
L["BINDING_TOGGLE_FARM_MODE"] = "Toggle Farm Mode"
L["BINDING_TOGGLE_TARGET_TRACKING"] = "Toggle Automatic Target Tracking"
L["BINDING_NOTHING_TO_CYCLE"] =
	"No Farm Mode Abilities are ticked. Tick some under Options > AddOns > Tracking Eye > Farm Mode > Abilities."

--------------------------------------------------------------------------------
-- Options Interface
--------------------------------------------------------------------------------

--[[
    Each section's description sells the feature. Each control's description is
    its mouseover tooltip: a pro tip the label and section don't already say. The
    mini-map menu reuses a control's label, never its description, since menu
    rows have no tooltip; the menu's feature summaries are the
    MENU_*_DESCRIPTION strings above.
]]

-- General

L["OPTIONS_DESCRIPTION"] =
	"Mini-map tracking menu and auto switcher for herb and ore gathering. Cycles Find Herbs and Find Minerals while you farm, restores tracking after death, and tracks targeted creatures while questing. Supports every tracking ability. Never miss a node."
L["OPTIONS_ENABLE_WELCOME"] = "Enable Welcome Message"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] = "Prints a one-line greeting in chat when Tracking Eye loads."
L["OPTIONS_ENABLE_MINIMAP"] = "Enable Mini-map Button"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Everything keeps running with the button hidden."
L["OPTIONS_MINIMAP_NO_TRACKING"] =
	"This character doesn't know a tracking ability yet, so the mini-map button stays hidden. It shows up as soon as you learn one."
L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"] =
	"%s is on, so its icon takes the button's place. Its switch is on the %s page."
L["OPTIONS_HOOK_BLIZZARD"] = "Use the Default Tracking Button"
L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"] =
	"The default tracking button opens the Tracking Eye menu too. Leave it off if another add-on already uses that button."
L["OPTIONS_FEATURES_HEADER"] = "Features"

-- Key Bindings

L["OPTIONS_KEYBINDS"] = "Key Bindings"
L["OPTIONS_KEY_SET"] = "Set Key"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Opens the game's key binding list, where Tracking Eye has its own section."
L["OPTIONS_KEYBINDS_DESCRIPTION"] = "Jumps to the next tracking ability with one key, even with Farm Mode off."
L["OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION"] = "Turns Farm Mode on or off without opening the mini-map menu."
L["OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION"] =
	"Turns Automatic Target Tracking on or off without opening the mini-map menu."

-- Slash Commands

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/te"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Opens the Options Interface for this add-on."

-- Persistent Tracking

L["OPTIONS_PERSISTENT_DESCRIPTION"] =
	"Never lose your tracking again. It comes right back after you die, shapeshift, or zone."
L["OPTIONS_ENABLE_PERSISTENT"] = "Enable Persistent Tracking"
L["OPTIONS_ENABLE_PERSISTENT_DESCRIPTION"] =
	"Waits until you're out of combat, so it never costs you a global cooldown mid-fight."
L["OPTIONS_FISHING_POLE_FISH_NAMED"] = "%s When You Equip a %s"
L["OPTIONS_FISHING_POLE_FISH_DESCRIPTION"] = "Your own pick comes back when you put the pole away."
L["OPTIONS_CAT_FORM_HUMANOIDS_NAMED"] = "%s: %s When You Shift Into %s"
L["OPTIONS_CAT_FORM_HUMANOIDS_STEALTH_DESCRIPTION"] =
	"Waits until you leave stealth, and your own pick comes back when you shift out."
L["OPTIONS_BATTLEGROUND_HUMANOIDS_NAMED"] = "%s: %s in Battlegrounds"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_DESCRIPTION"] = "Arenas count too, and your own pick comes back when you leave."

-- Automatic Target Tracking

L["OPTIONS_TARGET_TRACKING_DESCRIPTION"] =
	"Target a creature and the rest of its kind lights up on your mini-map. Great for questing!"
L["OPTIONS_ENABLE_TARGET_TRACKING"] = "Enable Automatic Target Tracking"
L["OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION"] =
	"Never switches in combat, so adds can't hijack your tracking. Looting a corpse won't switch it either."

-- Free Placement Mode

L["PLACEMENT_MODE"] = "Free Placement Mode"
L["OPTIONS_PLACEMENT_DESCRIPTION"] =
	"Crowded mini-map? Pull the tracking icon off it and park it anywhere on your screen."
L["OPTIONS_ENABLE_FREE"] = "Enable Free Placement Mode"
L["OPTIONS_ENABLE_FREE_DESCRIPTION"] =
	"Its spot is shared by all your characters and holds through reloads and UI scale changes."
L["OPTIONS_ICON_SHAPE"] = "Icon Shape"
L["OPTIONS_ICON_SHAPE_DESCRIPTION"] = "Circle matches the mini-map; Square sits neatly beside action buttons."
L["OPTIONS_SHAPE_CIRCLE"] = "Circle"
L["OPTIONS_SHAPE_SQUARE"] = "Square"
L["OPTIONS_ICON_SCALE"] = "Icon Size"
L["OPTIONS_ICON_SCALE_DESCRIPTION"] = "Resizes in place, so the icon keeps its spot."
L["OPTIONS_ICON_POSITION"] = "Icon Position"
L["OPTIONS_RESET"] = "Reset"
L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"] = "Puts the icon back in the middle of your screen."

-- Farm Mode

L["TAB_FARM_MODE"] = "Farm Mode"
L["OPTIONS_FARM_MODE_DESCRIPTION"] =
	"Herbs and ore on the same mini-map. Farm Mode flips between your tracking abilities while you travel, so no node slips past."
L["OPTIONS_ENABLE_FARM"] = "Enable Farm Mode"
L["OPTIONS_ENABLE_FARM_DESCRIPTION"] =
	"Pauses on its own in combat, towns, and instances unless you allow it there under Safety Conditionals. Farm Mode Status in the mini-map menu says why."
L["OPTIONS_SILENCE_TRACKING_SOUNDS"] = "Silence Sounds from Tracking Ability Casts"
L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"] =
	"Only Farm Mode's own switches go quiet. Tracking you pick yourself still makes its sound."
L["OPTIONS_ZOOM_MINIMAP_OUT"] = "Zoom Mini-map Out"
L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"] =
	"Zoomed all the way out, the mini-map shows tracked nodes from much farther away."
L["OPTIONS_FARM_ALLOW_WINDOWS"] = "While a Window Is Open"
L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"] =
	"Turn on to keep cycling with the world map or another window open, such as on a second monitor."
L["OPTIONS_FARM_ALLOW_RESTING"] = "In Towns & Inns"
L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"] =
	"Towns and inns have nothing to gather. Turn on to keep cycling there anyway."
L["OPTIONS_FARM_ALLOW_DUNGEONS"] = "In Dungeons & Raids"
L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"] =
	"Turn on to keep cycling inside dungeons and raids, such as on a mining run through Blackrock Depths. The Deeprun Tram counts as one."
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"] = "In Battlegrounds & Arenas"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"] =
	"Turn on to keep cycling in battlegrounds, such as for herbs and ore in Alterac Valley."
L["OPTIONS_FARM_ALLOW_COMBAT"] = "In Combat"
L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"] = "Each switch costs a global cooldown. Turn on to keep cycling mid-fight."
L["OPTIONS_FARM_ALLOW_STEALTH"] = "While Stealthed"
L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"] = "Stealth is for staying unseen. Turn on to keep cycling anyway."
L["OPTIONS_FARM_ALLOW_STANDING_STILL"] = "While Standing Still"
L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"] =
	"Standing still is when you eat, drink, gather, or read. Turn on to keep cycling anyway; a cast stands you up if you're sitting."
L["OPTIONS_FARM_ALLOW_TARGET"] = "With an Enemy Targeted"
L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"] =
	"Holds the cycle while you size up a fight. Turn on to keep cycling with an enemy targeted."
L["OPTIONS_FARM_ALLOW_TOOLTIP"] = "While Reading a Tooltip"
L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"] =
	"Holds the cycle while you hover over things, so a cast never fires mid-read. Turn on to keep cycling."
L["OPTIONS_FARM_MOVEMENT_CONDITIONS"] = "Movement Conditionals"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"] =
	"Farm your way, whether mounted, on foot, or in your class's travel form. Farm Mode cycles in any state you tick."
L["OPTIONS_FARM_SAFETY_CONDITIONS"] = "Safety Conditionals"
L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"] =
	"Farm Mode pauses itself at each of these. Turn one on to keep cycling there."
L["OPTIONS_FARM_MOUNTED"] = "Mounted"
L["OPTIONS_FARM_MOUNTED_DESCRIPTION"] = "Dismount at a node and the cycle waits while you gather."
L["OPTIONS_FARM_NOT_MOUNTED"] = "Not Mounted"
L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"] = "Stop to gather or eat and the cycle waits until you move on."
L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"] = "%s: Travel Forms"
L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"] = "%s counts too."
L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"] = "%s and %s count too."
L["OPTIONS_FARM_CLASS_STATE"] = "%s: %s"
L["OPTIONS_FARM_CHEETAH_DESCRIPTION"] = "Only cycles while you're on the move, like every other condition."
L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"] = "Handy on group gathering runs, where the whole party keeps your pace."
L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"] = "Great for gathering runs before your first mount."
L["OPTIONS_CYCLE_SPEED"] = "Cycle Speed"
L["OPTIONS_CYCLE_SPEED_DESCRIPTION"] =
	"Each switch costs a global cooldown, so a slower cycle clashes less with your own casts."
L["OPTIONS_FARM_ABILITIES"] = "Farm Mode Abilities"
L["TAB_FARM_ABILITIES"] = "Abilities"
L["OPTIONS_FARM_ABILITIES_DESCRIPTION"] =
	"Tick what you want to find. Farm Mode cycles every ticked ability this character knows and skips the rest."
L["OPTIONS_FEATURE_OFF_STATUS"] = "%s is off, so these settings aren't being used. Its switch is on the %s page."
L["OPTIONS_FARM_GROUP_GENERAL"] = "Professions & Racial Abilities"
L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"] = "Only cycles in %s, which counts as Not Mounted."
L["OPTIONS_FARM_PERSISTENT"] = "Include Persistent Tracking Ability"
L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"] =
	"Never comes up twice, even if it's also ticked below. Automatic Target Tracking swaps your target's kind in for it."

--------------------------------------------------------------------------------
-- Come & Get It
--------------------------------------------------------------------------------

--[[
    Not display copy. MATCH_* must equal the profession skill names exactly as
    the game client displays them in this language: they are substring-matched
    against the client's error text, so a loose or stylized translation silently
    stops Come & Get It from detecting herbs and ore at all. Where this
    language's clients disagree on a name, list every one, separated by
    semicolons.
]]

L["MATCH_HERB"] = "Herbalism"
L["MATCH_MINE"] = "Mining"

--[[
    Translator guidance. Each MSG_FORMAT_* string is the complete line drafted
    into the player's chat box, picked by what the player could not interact
    with. The code fills four %s placeholders in this fixed order: node name,
    x coordinate, y coordinate, zone name. Reorder the sentence freely for your
    language, but never reorder, add, or drop placeholders.

    The greeting closes on "!" so the node name starts a fresh clause with nothing
    in front of it. That is load-bearing, not stylistic: no article or adjective
    has to agree with a name whose gender and number are unknown until runtime, and
    English dodges a/an ("an Iron Deposit" vs "a Gold Vein") for free. If your
    language reads better with an article, attach it to a fixed word rather than to
    the placeholder.

    Don't add a raid marker or the add-on name: WoW Forever blocks raid markers
    in numbered channels such as Local (/1), and the line reads as the player
    talking.
]]

L["MSG_FORMAT_LOCKED"] = "Hey Rogues! %s at %s, %s in %s."
L["MSG_FORMAT_HERB"] = "Hey Herbalists! %s at %s, %s in %s."
L["MSG_FORMAT_MINE"] = "Hey Miners! %s at %s, %s in %s."

L["CHAT_TOO_LONG"] = "This callout is too long for chat, so the game won't send it. Shorten it before you press Enter."

-- Options

L["TAB_COME_AND_GET_IT"] = "Come & Get It"
L["OPTIONS_COME_AND_GET_IT_DESCRIPTION"] =
	"Found an herb you can't pick, a mineral vein you can't mine, or a locked treasure chest with no Rogue in sight? Right-Click it, and Come & Get It creates a message you can use to share or broadcast the coordinates. Being a hero has never been so easy."
L["OPTIONS_ENABLE_COME_AND_GET_IT"] = "Enable Come & Get It"
L["OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION"] =
	"Stays quiet in combat and in instances, so the chat box never grabs your keyboard mid-fight."
L["OPTIONS_OUTPUT_NAME"] = "Default Output"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "Guild reaches every guildmate online, whatever their layer or zone."
L["OPTIONS_OUTPUT_NOTE"] = "%s only reaches players on your layer."
L["OPTIONS_OUTPUT_CHANNEL1"] = "Local (/1)"
L["SAMPLE_EXAMPLE"] = "Example"
L["LOADING_ITEM"] = "Loading ID: %d"

--------------------------------------------------------------------------------
-- Feedback & Support
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Help Tracking Eye Level Up"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"This add-on was built by players who love this game and want to make it as fun as possible for everyone. We'll never ask for donations. The real satisfaction comes from knowing our work makes the game a little better for you. If it does, we'd love to hear about it!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Here are a few ways you can help us reach more players."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Share Feedback: Found a bug or have an idea? Let us know on Discord. Your feedback helps us improve the add-on, and pull requests are always welcome."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Tell a Friend: Know someone who might enjoy this add-on? Tell them about it. Word of mouth helps more players discover great add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite on CurseForge: Open the CurseForge link below, sign in, and click the star beneath the Download button. Favorites help more players discover the add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star on GitHub: Open the GitHub link below, sign in, and click Star in the top right. Stars help the project qualify for more free developer tools."
L["OPTIONS_LEVEL_UP_THANKS"] = "Thanks for choosing Tracking Eye!"

L["OPTIONS_FEEDBACK"] = "Feedback & Support"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Feedback & Support Links"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "To copy a link, click its box, then press Ctrl+A and Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"
