# Tracking Eye // Notes

> Where Tracking Eye departs from the Gogo1951 add-on Style Guide, kept so no review raises it again.

## Exceptions

### Legacy tracking reads

- **Departs from:** COMPATIBILITY → call a namespaced API directly, with no legacy fallback.
- **Instead:** Reads and clears tracking through the legacy tracking calls and Blizzard's mini-map tracking icon on any client that still ships them, and through C_Minimap's tracking list only on a client that doesn't.
- **Why:** Classic Era ships C_Minimap's tracking calls but reports an empty tracking list, so C_Minimap alone can neither see nor clear tracking there.

### Two History lead lines

- **Departs from:** `09 - Optional Create README.md` → Appreciation & History, "Pick the one lead line that is true."
- **Instead:** The README's History carries both lead lines: the takeover line over LindenRyuujin's Tracking Eye, and the shoulders line over Come & Get It.
- **Why:** Both are true of this add-on: Gogo1951 took it over from its original author and later rolled another Gogo1951 add-on into it.

### Menu screenshot under the TL;DR

- **Departs from:** `09 - Optional Create README.md` → Image Handling, "Images live in the feature blocks, one per block, and nowhere else."
- **Instead:** The README carries a screenshot of the mini-map menu directly under the TL;DR, ahead of the feature blocks.
- **Why:** The menu is where every feature is switched, so players see it before they read about any one feature.

### Free Placement Mode opens options

- **Departs from:** MINIMAP MENU → Features Mirror, every More Features row a compact `toggle` that switches its feature.
- **Instead:** Free Placement Mode's More Features row shows On or Off, but a click opens its options panel rather than switching it.
- **Why:** Turning it on is only the start: the player drags the icon into place and picks its shape and size, all of which they do in options.

### Typed herb and ore match words

- **Departs from:** GAME NAMES → a value that is itself the name of a skill doesn't belong in `Locales/`.
- **Instead:** Come & Get It tells an herb from an ore node by finding the skill word the game's "Requires" error shows, typed into every locale file.
- **Why:** No client API returns the words that error shows, so they can't be looked up by ID.

## Rejected Ideas

- **Persistent Tracking Ability picker on the options page.** Answer: no; the pick stays in the mini-map menu only. Why: the maintainer kept it as is in the 2026-12-05 UX Review.
- **Back to the Persistent Tracking pick when the target is cleared** (a switch under Automatic Target Tracking). Answer: no. Why: the maintainer kept it as is in the 2026-12-05 UX Review.
- **Come & Get It coordinates to one decimal** (always, or behind a switch). Answer: no; callouts keep whole-number coordinates. Why: the maintainer kept it as is in the 2026-12-05 UX Review.
- **Cycle Speeds past 10 seconds** (up to 20, in the options or the menu). Answer: no; Cycle Speed stays 2 to 10 seconds. Why: the maintainer kept it as is in the 2026-12-05 UX Review.
- **Farm Mode casting on a flight path** (a Safety Conditionals switch for it, from issue #37). Answer: no; Farm Mode always pauses on a flight path. Why: the maintainer doesn't want a tracking cast on a flight path (2026-12-09).
- **A Tracking Now line in Persistent Tracking's menu block** (what the mini-map tracks right now, above the picks). Answer: no; only Farm Mode's flyout shows Tracking Now. Why: the maintainer kept it as is in the 2026-12-09 UX Review.
