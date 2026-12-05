# Tracking Eye // Test Plan

Tracking Eye keeps your tracking up for you: one mini-map menu for every tracking ability, Farm Mode switching between herbs and ore while you ride, and tracking whatever kind of creature you target. This time we most want you to try Farm Mode's new Safety Conditionals, which let it keep cycling in towns, dungeons, battlegrounds, combat and more.

**Play on Classic Era, Season of Discovery, TBC Anniversary, WoW Forever, and MoP Classic.** If something looks wrong, tell us the check number and what you saw on [Discord](https://discord.gg/eh8hKq992Q).

## What's New

1. With Farm Mode on, hover Movement Conditionals and Safety Conditionals in the mini-map menu: each should count what's On and Off, open a flyout of switches, and match the Farm Mode options page.
2. Turn on In Towns & Inns under Safety Conditionals and ride through a town: Farm Mode should keep cycling instead of showing Paused.
3. Turn on In Dungeons & Raids and ride the Deeprun Tram, then In Battlegrounds & Arenas and ride in a battleground: Farm Mode should keep cycling in both.
4. Turn on In Combat and get into a fight while riding: Farm Mode should keep cycling, and on WoW Forever watch for Lua errors.
5. Turn on While Standing Still, With an Enemy Targeted, While Reading a Tooltip and While a Window Is Open: Farm Mode should keep cycling while you stand still, target an enemy, hover a tooltip or open the world map.
6. On a Hunter with Automatic Target Tracking on, target a beast inside a dungeon: Track Beasts should come on there too.
7. Open every Tracking Eye options page: nothing should overlap or run off the edge.

## Everything Else

8. Hover the mini-map button, pick a tracking ability under Persistent Tracking, then die and resurrect: your tracking should come back.
9. On a character with Herbalism and Mining, mount up and ride with Farm Mode on: tracking should switch between Find Herbs and Find Minerals.
10. On a Hunter with Automatic Target Tracking on, target a hostile beast, then an undead, and on WoW Forever do it in combat too, watching for Lua errors.
11. Bind **Toggle Farm Mode** and **Toggle Automatic Target Tracking** with Set Key on the main options page, then press each: the menu's On and Off should follow.
12. On a character without Herbalism or Mining, right-click an herb or ore vein: a callout should open in your chat box, and nothing goes out until you press Enter.
13. Open the options with `/te`, then with Tracking Eye Options in the mini-map menu: both should open inside the game's Options window, and TBC Anniversary is the one most likely to break.
14. In combat, try `/te` and Tracking Eye Options: the options should refuse to open, with a line in chat.
