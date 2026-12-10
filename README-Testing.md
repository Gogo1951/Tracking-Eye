# Tracking Eye // Test Plan

Tracking Eye keeps your tracking up for you: one mini-map menu for every tracking ability, Farm Mode switching between herbs and ore while you ride, and tracking whatever kind of creature you target. This time we most want you to try moving over from Come & Get It, which is now part of Tracking Eye, and Farm Mode's new While Stealthed switch.

**Play on Classic Era, Season of Discovery, TBC Anniversary, WoW Forever, and MoP Classic.** If something looks wrong, tell us the check number and what you saw on [Discord](https://discord.gg/eh8hKq992Q).

## What's New

1. Log in with Come & Get It still installed and turned on: a popup should say your settings moved over, then Reload Now, and your herb and ore callouts should still go to the channel you picked before.
2. Turn Come & Get It back on in the add-on list and log in again: a popup should say it has been turned off again.
3. With Farm Mode on, use Prowl or Shadowmeld while riding or walking: Farm Mode should show Paused, then keep cycling once you turn on While Stealthed under Safety Conditionals.
4. On a character with fewer than two tracking abilities, open the mini-map menu: Farm Mode shouldn't be there, but it should still be on the options page.
5. Look through the mini-map menu: rows show no tooltips, Safety Conditionals opens with a line saying what On means, and Automatic Target Tracking warns it may not work in all instances.
6. On MoP Classic, ride into Brawl'gar Arena under Orgrimmar with Farm Mode on: it should pause, as in a dungeon.

## Everything Else

7. Hover the mini-map button, pick a tracking ability under Persistent Tracking, then die and resurrect: your tracking should come back.
8. On a character with Herbalism and Mining, mount up and ride with Farm Mode on: tracking should switch between Find Herbs and Find Minerals.
9. On a Hunter with Automatic Target Tracking on, target a hostile beast, then an undead, and on WoW Forever do it in combat too, watching for Lua errors.
10. Bind **Toggle Farm Mode** and **Toggle Automatic Target Tracking** with Set Key on the main options page, then press each: the menu's On and Off should follow.
11. On a character without Herbalism or Mining, right-click an herb or ore vein: a callout should open in your chat box, and nothing goes out until you press Enter.
12. Open the options with `/te`, then with Tracking Eye Options in the mini-map menu: both should open inside the game's Options window, and TBC Anniversary is the one most likely to break.
13. In combat, try `/te` and Tracking Eye Options: the options should refuse to open, with a line in chat.
