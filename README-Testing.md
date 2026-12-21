# Tracking Eye // Test Plan

Tracking Eye keeps your tracking up for you: one mini-map menu for every tracking ability, Farm Mode switching between herbs and ore while you ride, and tracking whatever kind of creature you target. This time we most want you to try the mini-map menu's Farm Mode settings and taking a flight path with tracking on.

**Play on Classic Era, Season of Discovery, TBC Anniversary, WoW Forever, and MoP Classic.** If something looks wrong, tell us the check number and what you saw on [Discord](https://discord.gg/eh8hKq992Q).

## What's New

1. On a character with two or more tracking abilities, stand in a town with Farm Mode on and open the mini-map menu: Farm Mode should say Paused, with the reason only in the menu that opens beside it.
2. In the mini-map menu, open Farm Mode, then Cycle Speed, and pick a new speed from the list, which now runs from 10 seconds down to 2.
3. On a Hunter with Automatic Target Tracking on, target a different kind of creature than your pick tracks, then take a flight path: nothing should cast in the air, and your own pick should come back once you land and move.
4. Left-Click the mini-map button to open the menu, then Left-Click it again and leave your cursor there: the menu should stay closed.
5. On Classic Era, turn on Use the Default Tracking Button on the main options page, then click the game's own tracking icon to open our menu.
6. Turn on Diagnostic Tools in the options and press the Run All button on the Settings, Code, and Localization tabs, watching for errors.

## Everything Else

7. Pick a tracking ability under Persistent Tracking in the mini-map menu, then die and resurrect: your tracking should come back once you move.
8. On a character with Herbalism and Mining, mount up and ride with Farm Mode on: tracking should switch between Find Herbs and Find Minerals.
9. On a Hunter with Automatic Target Tracking on, target a beast, then an undead, and on WoW Forever keep switching targets in combat too, watching for errors.
10. On a Druid, turn on the Cat Form switch on the Persistent Tracking options page, then run around in Cat Form and out of it: tracking should switch to Track Humanoids, then back to your pick.
11. On a character without Herbalism or Mining, Right-Click an herb or ore vein: a callout should open in your chat box, and nothing goes out until you press Enter.
12. Open the options with `/te`, then with Tracking Eye Options in the mini-map menu: both should open inside the game's Options window, and TBC Anniversary is the one most likely to break.
13. In combat, try `/te` and Tracking Eye Options: the options should refuse to open, with a line in chat.
