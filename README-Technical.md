# Tracking Eye // Technical Reference

> Code map for working on Tracking Eye: where things live, how they connect, and the traps. Where this and the code disagree, the code wins.

## File Map

```text
TrackingEye/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── config.yml                   The New issue page's links, kept per add-on
│   │   ├── defect.yml                   Common-Core's Defect form, copied unchanged
│   │   └── request.yml                  Common-Core's Request form, copied unchanged
│   └── workflows/
│       ├── ci.yml                       Calls Common-Core: Lua 5.1 syntax, luacheck, StyLua, offline tests
│       ├── issue-labels.yml             Calls Common-Core: fills a new issue's missing Area, Priority and Type labels
│       └── package.yml                  Calls Common-Core: CurseForge and Wago release, library refresh
├── .gitattributes                       Shared from Common-Core
├── .gitignore                           Shared from Common-Core
├── .luacheckrc                          Lint config; its globals list is exactly the add-on's sanctioned globals
├── .pkgmeta                             Externals and ignore list; strips Tests, Data/Wrath, Data/Mainline, dev READMEs
├── TrackingEye_Vanilla.toc              Classic Era; lists Data/Vanilla then Data/Discovery. Every TOC: OptionalDeps ComeAndGetIt
├── TrackingEye_TBC.toc                  TBC Anniversary
├── TrackingEye_Camelot.toc              WoW Forever
├── TrackingEye_Mists.toc                MoP Classic
├── Bindings.xml                         The three key bindings; found at the root, never listed in a TOC
├── Data/
│   ├── Flavor.lua                       Flavor identity and the data folder this client built, from the TOC
│   ├── Data.lua                         Locale handle, links, panel registry, movement-state maps, timings, channels, palette
│   ├── {Game}/                          Shipped: Vanilla, Discovery, TBC, Camelot, Mists. Dev-only, no TOC: Wrath, Mainline
│   │   ├── Spells-{Game}.lua            Tracking spells and forms, creature types, movement buffs, Farm Mode defaults
│   │   ├── Zones-{Game}.lua             Maps that count as restricted though not instances
│   │   └── Game-IDs-{Game}.lua          The sample herb the Come & Get It Example line names
│   └── Default-Settings.lua             The AceDB defaults, profile and global scopes
├── Diagnostics/                         Diagnostics-Kit.lua is Common-Core's, copied unchanged; Manifests.lua and Message-Length-Come-and-Get-It.lua are Tracking Eye's own
├── Features/
│   ├── Core.lua                         Version, welcome, AceDB init, prune, Come & Get It handover, profile apply, the dispatcher
│   ├── Utilities.lua                    Spell lookups, game names, colors, secret-value accessors, state predicates
│   ├── Handover-Kit.lua                 Common-Core's Handover-Kit, copied unchanged; takes the retired Come & Get It add-on over
│   ├── Announcements.lua                Branded print and the Come & Get It line builder
│   ├── Tracking-State.lua               Runtime state, tracking reads and clear, the icon, the cast primitive, pollers
│   ├── Persistent-Tracking.lua          Resolver, the on/off setter, mid-play recasts, movement parking, login grace, post-resurrection
│   ├── Farm-Mode.lua                    Cycle cache, the farm tick, form-leave restore, mini-map zoom, ticker
│   ├── Farm-Pause-Reporting.lua         Why Farm Mode is idle, plus the window, tooltip and own-menu checks
│   ├── Cycle-Sound-Mute.lua             The cycle's one cast seam and its momentary sound-effects mute
│   ├── Target-Tracking.lua              The hunt, and flight detection for the farm tick
│   ├── Come-and-Get-It.lua              Error match, gate, compose, chat draft
│   ├── Key-Bindings.lua                 The three bindings' globals and the Set Key routes
│   ├── Free-Placement.lua               The anonymous free frame, its position round trip and reset, scale, shape and icon size
│   ├── Menu-Kit.lua                     Common-Core's Menu-Kit v2, copied unchanged; CI checks it byte for byte
│   ├── Minimap-Menu.lua                 The menu's blocks and flyouts on the kit's menu, the jobs rows and bindings share, Blizzard button takeover
│   └── Minimap-Button.lua               LDB launcher, LibDBIcon, icon fit, placement, launcher handlers
├── Includes/
│   ├── Images/
│   │   ├── Menu-Arrow.tga               The menu's submenu arrow; Common-Core's Menu-Kit, copied unchanged
│   │   ├── Menu-Plate.tga               The menu plate; Common-Core's Menu-Kit, copied unchanged
│   │   └── Tracking-Eye.tga             Add-on icon
│   └── Libraries/                       Vendored, refreshed from .pkgmeta on every release; never hand-edited
├── Locales/                             AceLocale strings
├── Options/
│   ├── Options-Kit.lua                  Common-Core's Options-Kit, unchanged: grid, rows, switches, lines, Example, registration, opener
│   ├── Options-Utilities.lua            The feature list ns.FEATURES, the kit's strings, the status line's gold name
│   ├── Options-General.lua              Root panel: intro, Welcome Message, Mini-map Button, Features, Key Bindings, /Commands
│   ├── Options-Persistent-Tracking.lua  Persistent Tracking panel and its overrides
│   ├── Options-Farm-Mode.lua            Farm Mode panel and its Abilities sub-panel
│   ├── Options-Target-Tracking.lua      Automatic Target Tracking panel
│   ├── Options-Come-and-Get-It.lua      Come & Get It panel, its live Example line and the sample herb's load handler
│   ├── Options-Free-Placement.lua       Free Placement Mode panel
│   ├── Options-Profiles.lua             Stock AceDBOptions table, returned unmodified
│   ├── Options-Feedback-Support.lua     The mandated Feedback & Support panel
│   └── Options.lua                      Panel registration in tree order, /te
├── Tests/                               Dev-only, stripped by .pkgmeta; runs on Lua 5.1
│   └── Run.lua                          Event-log noise filter and other-client character prune
├── LICENSE                              MIT
├── README.md
├── README-Notes.md
├── README-Technical.md
└── README-Testing.md
```

- Folders list files in TOC load order, dependency-first. Locales load before `Data/Data.lua` calls `GetLocale`; `Data/Flavor.lua` opens the data block; the flavor folder's files follow `Data/Data.lua`; `Data/Default-Settings.lua` closes it, because `ns.FARM_CYCLE_DEFAULTS` comes from the folder.
- `Data/Vanilla/` and `Data/Discovery/` files open with opposite `ns.IS_DISCOVERY` guards, so the one Vanilla TOC builds only one set.
- Every folder declares the same tables, empty where a flavor has no rows, so feature code never asks which flavor built one. Game IDs live only in the folders.
- `Data/Wrath/` and `Data/Mainline/` are forward prep: no TOC lists them and `.pkgmeta` strips them. Code still names `Mainline` (`ns.EXPANSION`, the icon fit) for when a TOC returns.
- `Options/Options-Kit.lua` opens the Options block, then `Options/Options-Utilities.lua`: every panel file aliases `ns.OptionsKit` at file scope. The panel files follow in `ns.FEATURES` order, `Options/Options.lua` last.
- The Diagnostics block loads between Features and Options: `Diagnostics/Diagnostics-Kit.lua` first, then the add-on's two files, which use its `ns` helpers at load. The kit reads their manifests only when a report runs or the panel draws, and carries the panel itself, so no Diagnostics file sits in the Options block.

## Architecture

### Namespace and Globals

- Every file takes `(ADDON_NAME, ns)`; everything shared hangs off `ns`.
- Globals, each because something outside the add-on's Lua must reach it:
    - `TrackingEyeDB`: the SavedVariables table. Only Diagnostics reads it raw; everything else goes through `ns.db`.
    - `SLASH_TRACKINGEYE1`, `SlashCmdList.TRACKINGEYE`: `/te`, in `Options/Options.lua`.
    - `TrackingEye_CycleFarmAbility`, `TrackingEye_ToggleFarmMode`, `TrackingEye_ToggleTargetTracking` and their `BINDING_NAME_TRACKINGEYE_*` names: the binding system can only call a global, and names it by a matching global (`Features/Key-Bindings.lua`). Each is also listed in `.luacheckrc`'s globals.
    - `TrackingEyeMenu`: the menu panel, named only so `UISpecialFrames` closes it on Escape. Its flyout is anonymous.
    - `TrackingEyeDiagnosticsScanTooltip`: Diagnostics-Kit's hidden tooltip, read where `C_TooltipInfo` lacks its getters; `GameTooltipTemplate` names its lines after the frame.
    - `GogoMenuKitOwner` and `GogoMenuKitSideTabs`: Menu-Kit's, shared with every other add-on that carries the kit (which menu is open, side-tab order). Never this add-on's to read or write.
- **Dead code:** `ns.GetTooltipLines` and its `TrackingEyeScanTooltip` frame (`Features/Utilities.lua`) have no caller since Diagnostics-Kit brought its own reader (`ns.DiagnosticTooltipLines`). Build nothing on them.
- `Core.lua` loads first yet calls most features: safe, since every call runs from an event and `ADDON_LOADED` fires after all files ran. Most calls are guarded (`if ns.RunFarmLogic then`); the icon, recast, out-in-the-world and settings-refresh calls aren't, since everything depends on them.
- `ns.FEATURES` lives in `Options/Options-Utilities.lua`, which loads after `Features/`; `Features/Minimap-Menu.lua` reads it only while drawing, never at file scope.

### Event Loop

- One hidden frame in `Features/Core.lua` handles every event; Diagnostics' probe frame only tests registration. `ns.EVENT_NAMES` is the only list: the dispatcher registers from it, and Diagnostics' Event Registration reads it back.
- `UNIT_FILTERED_EVENTS` registers `UNIT_SPELLCAST_SUCCEEDED` for `"player"` only.
- While the diagnostics log runs, every event passes through `ns:LogEvent` first, behind a `ns.diagnostics.logging` check, so logging off costs nothing.
- Routing worth knowing:
    - `ADDON_LOADED` (own name): AceDB, prune, Come & Get It handover, profile callbacks, options registration, free frame, icon.
    - `PLAYER_LOGIN`: LDB and LibDBIcon (`ns.InitMinimap`), the farm ticker (`ns.InitFarmMode`), `ns.PollUntilTrackingReady`, welcome.
    - `UNIT_SPELLCAST_SUCCEEDED`: tracking spells only: `ns.SetLastCast`, the mute's early lift, icon.
    - `MINIMAP_UPDATE_TRACKING`: icon, `ns.FlushIconAfterTrackingChange`, `ns.ScheduleEventRecast`.
    - `UPDATE_SHAPESHIFT_FORM`, main-hand `PLAYER_EQUIPMENT_CHANGED`: `ns.ScheduleEventRecast`, delayed past the form's global cooldown.
    - `PLAYER_ENTERING_WORLD`: `ns.StartLoginGrace`, hunt end once not `ns.IsOutInTheWorld()` (`ZONE_CHANGED_NEW_AREA` too; a hunt carries into an instance), placement (`ns:ApplyMinimapButton`), farm and texture cache invalidation. `SPELLS_CHANGED` shares the last three.
    - `PLAYER_DEAD` → `ns.OnPlayerDead` arms the post-resurrection recast; `PLAYER_UNGHOST` and `PLAYER_ALIVE` → `ns.OnPlayerAlive` fire it.
    - `PLAYER_UPDATE_RESTING`: ends a hunt when resting starts, then runs `ns.RunFarmLogic` at once instead of waiting a tick.
    - `LOOT_OPENED`/`LOOT_CLOSED` drive `ns.state.lootWindowOpen`: speedy-loot add-ons hide `LootFrame` while looting is still open.
    - `PLAYER_LOGOUT`: `ns.SaveFreeFramePosition`, then `ns.RestoreCycleSoundNow`.
    - `UI_ERROR_MESSAGE`: `ns.OnUIErrorMessage`. `UPDATE_BINDINGS`: `ns.RefreshSettings()`, for the General panel's bound keys.
    - `GET_ITEM_INFO_RECEIVED`: `ns.OnItemInfoReceived` (`Options/Options-Come-and-Get-It.lua`), which acts only while the Example line waits on the sample herb. Fires for every item the client loads.
- Bursts coalesce: `ns.ScheduleEventRecast` holds one pending recast behind its own flag, so a hunter's aspect spam (`UPDATE_SHAPESHIFT_FORM`) costs one recast.
- The farm ticker (`C_Timer.NewTicker`, `farmInterval`) runs whether or not Farm Mode is on: it is the only thing that sees a flight start or land, and the only refresh for pause reasons with no event.

### Combat Lockdown

No secure frames, no macros, no `PLAYER_REGEN_ENABLED`: nothing defers behind a dirty flag. Combat still decides:

- **Refuse:** `ns:OpenOptionsPanel` (Style Guide → Combat Guard), whichever way it is reached (`/te`, the menu's Options row, Free Placement Mode's More Features row), and the Set Key button's `ns:OpenKeyBindings`, which prints `CHAT_KEY_BINDINGS_IN_COMBAT` the same way.
- **Refuse and retry:** every automatic cast goes through `ns.CanCast()`, false in combat, except Farm Mode's cycle and its Cycle binding, which go through `ns.CanFarmCast()`: the same all-clear without the flight check, and combat refuses only while `farmPauseCombat` is set (Safety Conditionals' In Combat off). The ticker and form-leave restore retry next tick, `TryRecastPersistent` through `ScheduleRecast`, the post-resurrection recast after `RECAST_DEBOUNCE_SECONDS`, the hunt after `HUNT_RETRY_SECONDS`. The Cycle binding waits for the next press; the two Toggle bindings only switch a setting and cast nothing.
- **Drop, never replay:** a target picked in combat never starts a hunt; a Come & Get It draft in combat is discarded.
- **Secret values** on WoW Forever, below.

### Reading and Clearing Tracking

- `ns.GetActiveTrackingSpell()` (`Features/Tracking-State.lua`) is the only reader. Order: `MiniMapTrackingIcon` while visible (authoritative on Classic Era, where `GetTrackingTexture` misses racials), then `GetTrackingTexture` where shipped (its nil is final), then the `C_Minimap` list (WoW Forever, which has neither). README-Notes → Legacy tracking reads.
- `C_Minimap` entries count only when backed by one of the add-on's spells (`spellID`, or texture for a spell entry without one), so a town service never reads as tracking.
- `ns.CancelActiveTracking()` is the only clear: `CancelTrackingBuff` where shipped, else `C_Minimap.SetTracking(index, false)` per own entry. Never `ClearAllTracking`.
- **The mirror is a positive signal only.** On Classic Era it lags by up to minutes and nil also means "nothing tracked". A read naming the spell means "skip the cast"; anything else falls through to a cast, which is a harmless refresh.

### Decide → Cast → Confirm (Main Pipeline)

1. **Decide.** The menu pick, `ns.GetPersistentSpell()` for every Persistent Tracking recast, the farm cycle, or a hunt. Automatic callers check `ns.CanCast()`.
2. **Cast.** `ns.CastTracking(spellId)`: `IsPlayerSpell`, the Cat Form gate, cooldown or GCD (treated alike: every caller retries), stamps `ns.state.lastTrackingCastAt`, `pcall(CastSpellByID)`. Returns true only when it reached the cast. It doesn't check `ns.CanCast()`: a menu click must always cast.
3. **Confirm.** `UNIT_SPELLCAST_SUCCEEDED` → `ns.SetLastCast`. The cast never writes `lastCastSpell`: a silent failure recorded as success suppresses the retry.

- `ns.SetLastCast` is the only writer of `lastCastSpell`, on evidence: the success event, `ns.UpdateIcon` adopting pre-session tracking, `TryRecastPersistent` finding the spell up. Cleared by Clear Tracking and by leaving Cat Form with Cat Form tracking recorded. Runtime-only.
- In-flight windows while the mirror catches up: `ns.CAST_IN_FLIGHT_SECONDS` for casters, `ns.ICON_IN_FLIGHT_SECONDS` for the icon. `ns.state.mirrorConfirmedCast` latches once the mirror reports `lastCastSpell`; after that a nil read is a real cancel.

### Icon Resolution

- `ns.UpdateIcon()` reads only `ns.GetActiveTrackingSpell()`. Steps: drop Cat Form tracking from `lastCastSpell` outside Cat Form; adopt the active spell only while `lastCastSpell` is nil; latch `mirrorConfirmedCast`; show the active spell, or `lastCastSpell` inside the icon window until the latch, else `ns.ICON_DEFAULT`.
- No fallback to the saved pick: every such fallback showed a stale icon. The icon never dims for a pause; the menu's Farm Mode Status is the one surface.
- It also caches the pause reason (`ns.state.farmPauseReason`, `farmPauseState`; its only writer) and redraws an open menu.
- `ns.ClearTracking()` is the other writer: forces the default icon, since the cancel is asynchronous, then `ns.RefreshSettings()`, since the pick it clears is a saved setting.
- Pollers in `Features/Tracking-State.lua` only shave latency: `ns.PollUntilTrackingReady` at login until the Blizzard icon has a texture; `ns.FlushIconAfterTrackingChange` re-runs the icon a few times after a tracking change, coalesced by a flag.

### Caching

- **Texture reverse map** (`Features/Tracking-State.lua`): texture → spell, built lazily from `ns.TRACKING_IDS`. Cold `C_Spell.GetSpellTexture` nils during the login storm leave gaps, so `SPELLS_CHANGED` and `PLAYER_ENTERING_WORLD` mark it dirty (`ns.InvalidateTextureCache`). Never a completeness test: an ID the client lacks never resolves.
- **Names are never stored.** Spell names and icons come from `C_Spell` at runtime; a nil name filters the ID out of every list. The `ns.Get*Name*` helpers in `Features/Utilities.lua` return `""`, never typed text, while a record is cold.
- **Player states** (`ns.GetPlayerStates`): a frame-scoped memo keyed on `GetTime()`. Recomputed unstamped while `ns.db` is nil; `ns:ApplyProfile` and the menu's condition toggles call `ns.InvalidatePlayerStates()`.
- **Farm cycle** (`Features/Farm-Mode.lua`): below.
- **No item cache.** `ns.IsFishingPoleEquipped` uses `C_Item.GetItemInfoInstant`, which never comes back cold. The Come & Get It Example's herb name (`C_Item.GetItemNameByID`) shows `LOADING_ITEM` with the ID, requests the item, sets a waiting flag, and redraws that panel when `ns.OnItemInfoReceived` sees `ns.SAMPLE_HERB_ITEM_ID` arrive.

### Secret Values

- WoW Forever carries Retail's secret values: in combat an aura read throws, and cooldown, casting, identity and unit-stat reads can't be compared. `C_Secrets` (called directly on every flavor) answers first; each read sits behind an accessor in `Features/Utilities.lua` with a safe default:
    - `ns.GetSpellCooldown`: nil (not cooling down; the cast decides).
    - `ns.IsPlayerCasting`: true (hold and retry).
    - The buff scan behind `ns.GetPlayerStates`: the last readable scan.
    - `ns.GetUnitCreatureType`: nil (no hunt).
    - `ns.IsPlayerMoving`: false (wait for movement).
- `ns.HasAttackableTarget`'s reads and `UnitIsPlayer` never go secret and are called directly. Diagnostics probes read through the same accessors.

### Client Differences

- The TOC decides the flavor: `Data/Flavor.lua` reads `## X-Flavor` and the active season, never `WOW_PROJECT_ID`.
- Each difference lives in the first place that can hold it: the data (a missing row hides its option: Find Fish's override where `ns.SPELLS.FISH` is nil, a condition where `ns.IsMovementStateDetectable` is false); API presence (tracking reads, zoom buttons, Set Key routes, tooltip read), never a truthy result; frame presence (the Blizzard button takeover); secret values.
- The one direct flavor test in feature code is the icon fit in `ns.InitMinimap`.

### Settings Refresh

- `ns.RefreshSettings()` (Options-Kit) is where every settings change ends: `NotifyChange` on every `ns.OPTIONS_REGISTRY` panel, then `ns.RefreshMenu()`. Every panel setter, every menu row and button click (the kit's `afterChange`), the Toggle bindings (`ns.RunMenuJob`), `ns.ClearTracking` and `ns:ApplyProfile` call it.
- AceConfig re-evaluates a widget's dynamic `name`, `get` and `hidden` only on a redraw, and the menu redraws only when told: a writer that skips it leaves both showing the old value.
- The sample herb's load notifies only its own panel.

### Persistent Tracking

- **Resolver:** `ns.GetPersistentSpell()` (`Features/Persistent-Tracking.lua`), first match wins, each override requiring the spell known: Track Humanoids in a battleground or arena (`battlegroundHumanoids`), Druid Track Humanoids in Cat Form (`catFormHumanoids`), Find Fish with a pole in the main hand (`fishingPoleFish`), the running hunt while out in the world, then `selectedSpellId`. Every restore path reads it, so none knows about overrides or hunts.
- **On/off:** `ns.SetPersistentTracking(enabled)`, shared by the options switch (through `ns.FEATURES`) and the menu's Toggle row. Switching on calls `TryRecastPersistent` at once.
- **Mid-play recast:** `TryRecastPersistent` (exported as `ns.TryRecastPersistent`). Bail chain: off or nothing resolved; in a farm state; unknown spell; inside `LOGIN_GRACE_SECONDS`; provably up (sync `lastCastSpell`, re-latch, stop: this ends retry chains); own cast in flight (reschedule); standing still (park); `ns.CanCast()` refuses, cooldown, or inside `RECAST_DEBOUNCE_SECONDS` of the last attempt (reschedule); else cast.
- **Temporary bails retry, never swallow.** On Era no further tracking event may fire. `ScheduleRecast` coalesces behind `recastRetryPending`, separate from the event-burst flag.
- **Waiting for movement:** with `ns.IsPlayerMoving()` false, the recast and the post-resurrection recast park in a set with no timer. `PLAYER_STARTED_MOVING` → `ns.OnPlayerStartedMoving` runs them once after `MOVEMENT_SETTLE_SECONDS`; the set is swapped before the calls and each re-checks. The farm tick holds the same way. A hunt's cast doesn't wait.
- **Login blackout:** `ns.StartLoginGrace` anchors `ns.state.enteredWorldAt` on every `PLAYER_ENTERING_WORLD` and schedules a catch-up recast after the window. Solved by time, never by reading nil.
- **Post-resurrection:** `ns.OnPlayerAlive` never consults the mirror (resurrection really clears tracking). Armed only by `ns.OnPlayerDead` (`PLAYER_DEAD`, or entering the world dead): `PLAYER_ALIVE` also fires at login and on releasing spirit. `resurrectRecastPending` coalesces the corpse-run pair. Lasting bails end the chain; a `ns.CanCast()` or cast refusal retries after `RECAST_DEBOUNCE_SECONDS`.
- **Profile change:** `ns:ApplyProfile` ends any hunt, then calls `ns.TryRecastPersistent()` itself, since `ns.EndHunt` recasts only when a hunt was running.

### Farm Mode

- **Tick:** `ns.RunFarmLogic()` (`Features/Farm-Mode.lua`), in order: `ns.HandleFlightState`; re-resolve the pause reason and refresh only on change (above every hold, so the status stays honest); stop without `ns.db`, or with Farm Mode off and no run to wind down (`wasFarming` clear); hold for an options panel, then the own menu, a blocking window (`ns.IsFarmHeldByWindow`), an attackable target (`farmPauseTarget`), any other tooltip (`farmPauseTooltip`); **form-leave restore**, only while moving; Farm Mode off, or standing still with `farmPauseStandingStill`; a zone hold (`ns.GetFarmZoneHold`); not in a farm state or `ns.CanFarmCast()` refuses; empty cycle; run start (zoom out, end any hunt); cast; set `wasFarming`.
- **Form-leave restore** runs ahead of the Farm Mode and Safety Conditionals gates, so switching Farm Mode off mid-run or dismounting in town still restores the ability. `wasFarming` stays set until the restore reports done; a temporary refusal retries next tick.
- **Cast step:** a one-entry cycle recasts only when not provably up and not in flight (how an outside cancel gets noticed). Longer cycles go through `ns.AdvanceFarmCycle()`, which skips an entry equal to `lastCastSpell` and is shared with the binding.
- **`ns.CanCast()`** (`Features/Utilities.lua`): dead or ghost, on a flight path (callers retry until the landing), stealthed, casting or channeling, combat, loot window open, something on the cursor. A cast ends a channel, closes a Classic loot window, and drops a cursor item. `ns.CanFarmCast()` beside it is the cycle's own copy of that list, combat checked only while `farmPauseCombat` is set and stealth only while `farmPauseStealth` is (each defaulting to held before `ns.db` exists); it repeats every other condition but the flight check, so a new one goes in both. The cycle never runs on a flight anyway (`taxi` never farms), so only the Cycle binding's own press can cast there.
- **Safety Conditionals:** eight `farmPause*` profile keys (resting, dungeons, battlegrounds, combat, stealth, target, tooltip, `farmPauseForWindows`), plus `farmPauseStandingStill`, which the options and the menu show last under Movement Conditionals. Each key saves whether Farm Mode **pauses** there, default true; every switch shows the opposite (On = keeps cycling), through `PauseToggle` (`Options/Options-Farm-Mode.lua`) and `FARM_PAUSES`/`SafetyRows` and `MovementRows` (`Features/Minimap-Menu.lua`). None is gated by class. Each matching pause reason reports only while its key is set (`FARM_PAUSED_STEALTHED` behind `farmPauseStealth`).
- **Farm states:** `ns.GetPlayerStates()` returns `(isCat, isFarming, movementState)`. States: `taxi` (never farming), `mounted`, `travelForms`, `cheetah`, `pack`, `ghostWolf`, `foot`, checked in that order. `ns.MOVEMENT_STATE_TOGGLES`, `ns.MOVEMENT_STATE_CLASS`, `ns.CLASS_STATE_ORDER` (`Data/Data.lua`) tie each to its toggle, class, and place in the on-foot reason. Cat Form counts as `foot`; `isCat` only gates Cat Form tracking. No Eagle Eye state: a cast ends that channel.
- **Cycle cache:** `BuildCycleCache` sorts every enabled, known `farmCycleSpells` entry, Cat Form tracking only in Cat Form, plus the resolved persistent spell once when `farmIncludePersistent` is on (a duplicate would double its airtime). It records the Cat Form state it was built for; `EnsureCycleCache` rebuilds on change. `ns.InvalidateFarmCache()` on `SPELLS_CHANGED`, entering the world, main-hand change, profile change, hunt change, pick or clear, and every relevant toggle. `ns.GetFarmCycleCount` and `ns.GetFarmCycle` (a copy, for Diagnostics) are the outside readers.
- **Pause reporting:** `ns.GetFarmPauseReason()` (`Features/Farm-Pause-Reporting.lua`) returns a locale key and, for movement reasons, the state whose buff the sentence names; `ns.FormatFarmPauseReason` fills names. Nil while Farm Mode is off. Settled reasons first (dead, taxi, instance, resting, empty cycle via `ns.GetEmptyCycleKind`, movement), transient ones only while farming. Each pairing is one precomposed key.
- **The own menu holds but is never a reason.** Opening the menu is how the player reads Farm Mode Status, so the status names what Farm Mode would be doing apart from the menu. Menu rows draw no tooltip, so `ns.IsTooltipShowing` counts any visible `GameTooltip`; `ns.IsOwnMenuShowing` is checked only by the tick.
- **Holds vs `ns.CanFarmCast()`:** options panel, window, tooltip, own menu, target, standing still and the zone holds are tick holds; they stop the cycle but not the binding. A `ns.CanFarmCast()` condition stops both.
- **Window and panel checks:** `ns.IsBlockingWindowOpen` sweeps `UIPanelWindows` plus `EXTRA_BLOCKING_FRAMES`. The tick and the pause reason ask `ns.IsFarmHeldByWindow`, which skips the sweep while `farmPauseForWindows` is off (Safety Conditionals' While a Window Is Open on); the options window holds either way, through its own check. `ns.IsOptionsPanelOpen` (Options-Kit) reads `IsVisible()` live across every frame `Kit.RegisterPanel` captured.
- **Cycle Speed:** `ns.FARM_INTERVAL_MIN`, `_MAX` and `_STEP` (`Features/Farm-Mode.lua`) are the one range, read by the options dropdown's choices and the menu's `FLYOUTS.speed`; both count in half-seconds, the dropdown up from the shortest, the flyout down from the longest with each value on the row's right. `ns.FormatFarmInterval` is the one number format. `ns.SetFarmInterval` (the flyout's writer) snaps to the step, clamps, and restarts the ticker; the dropdown writes a listed choice and restarts it itself.
- **Mini-map zoom:** `ZoomMinimapOutForRun` on the run's first casting tick only; never puts the player's zoom back; re-enables zoom-in and disables zoom-out on whichever button pair the client has.
- **Cat Form tracking:** `ns.CAT_FORM_ONLY` (`Features/Utilities.lua`). Gated in `ns.CastTracking`, `BuildCycleCache`, `ns.GetEmptyCycleKind`, the form-leave restore, the post-resurrection recast and `ns.UpdateIcon`; never a Persistent Tracking pick in the menu (the Cat Form override covers it); absent from `ns.CREATURE_TYPE_DATA`.

### Cycle Sound Mute

- Every cycle cast (ticker and binding) goes through `ns.CastCycleSpell` (`Features/Cycle-Sound-Mute.lua`); every other cast calls `ns.CastTracking` and keeps its sound.
- `Sound_EnableSFX` is the only lever: the cast audio is the spell's SoundKit, never `PlaySound`, so `MuteSoundFile` has nothing to take.
- The audio fires on server confirmation, not inside `CastSpellByID`. The mute holds until `ns.NotifyTrackingCastSucceeded` plus `ns.CYCLE_MUTE_TAIL_SECONDS`, capped by `ns.CYCLE_MUTE_SECONDS`; restores are generation-stamped.
- Cast first, arm second; nothing written when SFX is already off; the exact read value is restored; `ns.RestoreCycleSoundNow` on logout and when the option is switched off (panel and menu alike).

### Restricted Zones

- `ns.GetFarmZoneHold()` (`Features/Utilities.lua`), Farm Mode only (the tick and `ns.GetFarmPauseReason`, which reports dungeon and battleground alike as `FARM_PAUSED_INSTANCE`): `"battleground"` for a pvp or arena instance, `"dungeon"` for any other instance or an instance map ID (eighth return of `GetInstanceInfo`) in `ns.RESTRICTED_MAP_IDS`, `"resting"` for `IsResting()`, each only while its Safety Conditionals switch is off.
- Deliberately simple: no city or battleground tables. Farm Mode pauses wherever resting is set (while In Towns & Inns is off), battlegrounds are told apart only by `IsInInstance`'s instance type, and it reacts only as fast as the client sets it. `Features/Core.lua` cites this section.
- `ns.IsOutInTheWorld()`, Automatic Target Tracking's own rule: not on a taxi and not `IsResting()`. Instances count; it never reads Farm Mode's holds or switches.

### Automatic Target Tracking

- `Features/Target-Tracking.lua`. Out in the world, the targeted creature's kind stands in for the pick. Runtime only (`ns.state.huntSpellId`); nothing automatic writes `selectedSpellId`.
- Keyed by creature type ID (`UnitCreatureType`'s second return, locale-proof). `ns.CREATURE_TYPE_SPELLS` is built from `ns.CREATURE_TYPE_DATA`; `ns.GetCreatureTypeSpell` returns the first known candidate.
- `ns.OnPlayerTargetChanged` bails: feature off; not out in the world, or in combat; no living attackable target, or a player; no known candidate; same hunt. Otherwise set the hunt and cast at once.
- Each hunt change bumps `huntGeneration` (retiring old retries), invalidates the farm cache, refreshes the icon. The cast skips while farming without `farmIncludePersistent`.
- Ends only at a context break, via `ns.EndHunt(restorePersistent)`: a Farm Mode run starting, resting, a flight (`ns.HandleFlightState`, restore after landing), a menu pick, Clear Tracking, the feature off (`ns.SetTargetTracking`, behind the switch, the menu row and its click), a profile change. Run start, pick and Clear pass false; they set tracking themselves.

### Come & Get It

- Gate → detect → compose → write, entered from Core's `UI_ERROR_MESSAGE` through `ns.OnUIErrorMessage`.
- **Gate** `CanAnnounce`, before any matching: toggle (`ns.db.global.comeAndGetIt`), not in an instance, not in combat, `ns.ANNOUNCE_COOLDOWN`.
- **Detect** `ns.MatchError(messageID, message)`: `ERROR_STRING_MAPPING` by GlobalStrings name via `GetGameMessageInfo` (locked chests, `ns.ERROR_STRING_LOCKED_CHEST`), then `SKILL_MAPPING` by lowercased substring of `L["MATCH_HERB"]`/`L["MATCH_MINE"]`, each may list several names split on `;`. Kept on `ns` for the Diagnostics noise filter.
- **Compose** `AnnounceNode`: map, position (exact `0, 0` bails), zone, node name from `GameTooltipTextLeft1` only while `GameTooltip:IsShown()`, bail when the tooltip shows an item (bag lockboxes raise the same error). Line from `ns:BuildAnnounceMessage` (`Features/Announcements.lua`), pipes stripped.
- **Write** `ChatFrameUtil.OpenChat(command .. " " .. line, ChatFrame1)`, skipped while the player is typing; cooldown stamped only after an open. Over `ns.CHAT_MESSAGE_MAX_LENGTH` bytes prints `CHAT_TOO_LONG` but opens whole, measured without the command.
- **Draft shape:** `/1 Hey Miners! Rich Thorium Vein at 25, 54 in Eastern Plaguelands.` Each `MSG_FORMAT_*` body has four `%s`: node, x, y, zone. No marker, no add-on name: it is the player's line.
- **Channels:** `ns.OUTPUT_CHANNELS` (`Data/Data.lua`) drives the command lookup, the dropdown and the Example line. Blizzard channels label with `labelGlobal`; Local uses `labelKey`. A stale saved key falls back to `ns.DEFAULT_OUTPUT_CHANNEL`.
- **Example line** (`Options/Options-Come-and-Get-It.lua`): the herb draft as it would land in the picked channel, built with the same `ns:BuildAnnounceMessage`, the channel's chat color and `prefixGlobal`, and `ns.SAMPLE_HERB_ITEM_ID`. `RenderExample` returns only the chat line; `Kit.Example` draws the Example label and indents the line under it.
- Default Output is a `Kit.LabelRow` whose helper line, under the dropdown, says Local (/1) only reaches players on your layer.

### Come & Get It Handover

- The retired Come & Get It add-on (folder `ComeAndGetIt`, table `ComeAndGetItDB`) is taken over by `TakeOverComeAndGetIt` (`Features/Core.lua`) through Handover-Kit's `Kit.TakeOver`, on the line after `PruneOtherClientCharacters()`, guarded on `ns.HandoverKit`. Every TOC lists `ComeAndGetIt` in `## OptionalDeps`, so its table is loaded first.
- The kit deep-copies the old table into `ns.db.global.handover.ComeAndGetIt` once, runs `applyAccount` once per account, disables the old add-on for every character, and shows its reload popup after the welcome line. No `applyProfile`: every Come & Get It setting is account-wide here.
- `applyAccount` turns `comeAndGetIt` on (the player was running it) and copies the old `defaultOutput` to `comeAndGetItOutput` only when `IsOutputChannel` finds it in `ns.OUTPUT_CHANNELS`. The old profile is the copy's `profileKeys` entry for this character, else `"Default"`. The old welcome switch is not carried over.
- `COME_AND_GET_IT_DEFAULTS` is the old add-on's own AceDB default, not ours: AceDB stripped every default-valued key from the old table on save, and the kit fills them back from it.
- Not a migration: no `MIGRATION` tag, no removal date (Style Guide → SAVED VARIABLES → Retired Add-ons). The Come & Get It Context report prints whether the old add-on is loaded, its table present, and the copy and account step done.

### Mini-map Menu

`Features/Minimap-Menu.lua` builds the entries; Menu-Kit v2's `Kit.CreateMenu` draws, places, opens, closes and redraws them and routes the launchers' clicks. Every row is a plain click, so a controller cursor reaches everything.

- **Blocks:** header (name, version), then per feature `Kit.FeatureBlock`: a gold title with its state on the right, a white `MENU_*_DESCRIPTION` line, any note, any rows of its own, a blue Toggle row, any rows after it. Then `Kit.MoreFeatures` and `Kit.OptionsRow`.
    - **No row tooltips.** Menu-Kit v2 draws none, so what a tooltip would say is a line in the menu: a Cat Form-only ability in Farm Mode's flyout gets a gray `OPTIONS_FARM_CAT_FORM_NOTE_NAMED` note under it, and `FLYOUTS.safety` opens with `OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION`, saying what On means there.
    - **Persistent Tracking:** On/Off. Known abilities as choice rows inside the block (never Cat Form tracking; works with the feature off); Toggle goes through `ns.SetPersistentTracking`; Clear Tracking after Toggle while something is picked or tracked, carrying `click = "RightButton"`; the kit names that click on its right from `Kit.SetText`'s `clicks`. Flyout: the overrides whose spell this character knows, while on.
    - **Farm Mode:** shown only when `ns.KnowsFarmCycle()` (two or more tracking abilities known, Cat Form-only ones included; with one there is nothing to cycle); hiding it never changes the setting, and the options page always shows it. The same test is the feature's `gate` in `ns.FEATURES`, but the kit reads `gate` only for More Features rows, so `BuildMainEntries` tests it itself. Active, Paused or Off; the block never says why it is paused. Flyout while on: Farm Mode Status and its reason note (the only place the reason shows), Tracking Now (`ns.GetActiveTrackingSpell()`), the Cycle Speed value row opening `FLYOUTS.speed` (its choices, a third level), Include Persistent Tracking Ability, known abilities (Cat Form tracking included), a Movement Conditionals and a Safety Conditionals row, each opening its own flyout (`FLYOUTS.movement`, `FLYOUTS.safety`, a third level) and counting its switches Off | On on its right (`CountText`, the rows built once for both), Silence Sounds, Zoom Mini-map Out. Movement's class rows need `ns.KnowsMovementState`; While Standing Still closes it.
    - **Automatic Target Tracking:** shown only when `ns.KnowsHuntAbility()`; a `MENU_TARGET_NOTE` note under the description; no flyout; Toggle goes through `ns.RunMenuJob("target")`.
    - **More Features:** the kit's row, its right side counting On and Off, its flyout one switch per `ns.FEATURES` entry without `block` (Come & Get It, Free Placement Mode). A switch goes through the feature's `apply`; an entry with `opensOptions` opens that panel and closes the menu instead (README-Notes → Free Placement Mode opens options).
- **Jobs:** `JOBS` holds what a row and a key binding share (clear, farm, target). `ns.RunMenuJob(key)` runs one, then `ns.RefreshSettings()`; the Farm Mode and Target Tracking Toggle rows and both Toggle bindings call it, so neither can drift.
- **Button clicks:** both launchers hand every click to `ns.HandleMenuClick` → the kit's `menu:HandleClick`. Left-Click opens and holds the menu, or closes one it already holds. Any other click rebuilds the main entries and runs the one whose `click` matches (Shift prefix plus button): only Clear Tracking carries one, so Right-Click does nothing while that row is hidden. No `fallback`, no Shift clicks, no mouse wheel. Before `ns.db` exists every click is swallowed.
- **Rules:** a title opens a flyout only when it has rows (else it is a plain heading). Class rows show only to a character who knows the spell, tested by character, never by form, mount, zone or gear; the options keep every row. Picks close the menu; switches keep it open. The display toggles, Come & Get It's channel and Free Placement's shape, size and position reset stay on the options pages.
- **No Next Switch row:** the cycle holds while the menu is open (`ns.IsOwnMenuShowing`), so a countdown shown there would never come true. Tracking Now is the only cycle read-out.
- **Picks** (`PickPersistent`): end any hunt without restore, write `selectedSpellId`, invalidate the farm cache, clear `wasFarming`, `ns.CastTracking` directly. The menu is the only way to set the pick; a cast from anywhere else is never adopted as one.
- **Every change** ends in the menu's `afterChange`, `ns.RefreshSettings()`, which redraws the menu and any open panel.
- **Open and close:** `Kit.CreateMenu` publishes `ns.ShowMenu(anchor, flyoutKey, how)`, `ns.HideMenu`, `ns.RefreshMenu` (`Kit.RefreshAll`), `ns.IsMenuShown`, `ns.IsMenuFrame` and `ns.OpenFlyout`. Hover opens it, Left-Click holds it; the kit places it toward the screen's open side and closes it after its own hover or click delay once the cursor leaves launcher, menu and flyouts; also on launcher hide (unless the cursor is on the menu or aiming at a flyout), Escape (it adds `TrackingEyeMenu` to `UISpecialFrames`), a pick. Entering a title opens its flyout.
- **Cursor test:** `Kit.IsCursorOver` reads `GetCursorPosition`, which a controller's virtual cursor also reports.
- **Menu Kit** (`Features/Menu-Kit.lua`, with `Includes/Images/Menu-Plate.tga` and `Menu-Arrow.tga`): Common-Core's Menu-Kit v2, adopted whole and CI-checked byte for byte; row kinds are listed in its header comment. Every string it draws comes from `Kit.SetText` at load, from the `MENU_*` keys. Close delays, gaps, placement and flyout overlap are the kit's; `Features/Minimap-Menu.lua` keeps none of its own.
- **Blizzard button takeover:** `ns.ApplyBlizzardTrackingHook()`, gated on `ns.db.global.hookBlizzardTracking`. Only where `MiniMapTracking` exists without `MiniMapTrackingButton` (Classic Era, `ns.HasBlizzardTrackingButton`); elsewhere that button opens Blizzard's own menu on mouse-down, which no script swap stops, and the option hides. Replaces `OnMouseUp` (not `HookScript`) with a menu open on any button, no click jobs, and restores the saved handler, nil included.

### Mini-map Button and Free Placement

- `ns.InitMinimap()`: LDB launcher (`label` is the add-on title) with `OnEnter` (not `OnTooltipShow`) so every display opens the menu on hover; LibDBIcon with `ns.db.global.minimap`. On Camelot and Mainline the icon is sized, anchored and masked by hand.
- `ns:ApplyMinimapButton()`: no tracking ability → neither shows. Free Placement on → free frame shows, LibDBIcon hides without touching `minimap.hide`. Ends by re-applying the free frame's scale and shape.
- `ns.HandleLauncherEnter`/`ns.HandleLauncherClick` serve both launchers; both take every mouse button (the free frame registers `AnyUp`, and drags on the left button). `ns.HandleLauncherClick` drops Shift + Left-Click, which the kit would count as Left-Click, then hands the rest to `ns.HandleMenuClick`.
- **Free frame** (`Features/Free-Placement.lua`): created with a `nil` name. Position is `ns.db.global.freePos`, the center times effective scale, anchored `CENTER` to `UIParent` `BOTTOMLEFT`; `SaveFreePosition`/`ApplyFreePosition` round-trip it. Saved on drag stop and at logout only while shown. Re-applied after create, after `SetScale`, before every show, and after a drag. `SetUserPlaced(false)` on every apply. `ns.ResetFreeFramePosition` (Icon Position's Reset, disabled while `freePos` is nil) nils `freePos` and re-applies, which centers the frame.
- **Shape:** `ns.UpdateFreeFrameShape` swaps prebuilt textures and resizes the icon (`CIRCLE_ICON_SIZE` fits Blizzard's tracking border, `SQUARE_ICON_SIZE` lines up with action buttons); the square border is the square icon plus one point a side.

### Key Bindings

- `TRACKINGEYE_CYCLE_FARM_ABILITY` → `TrackingEye_CycleFarmAbility` → `ns.AdvanceFarmCycle()`. Manual: not gated on `farmMode`, but obeys `ns.CanFarmCast()`. An empty cycle prints its reason from `EMPTY_CYCLE_MESSAGES`, keyed by `ns.GetEmptyCycleKind`.
- `TRACKINGEYE_TOGGLE_FARM_MODE` and `TRACKINGEYE_TOGGLE_TARGET_TRACKING` → `ns.RunMenuJob("farm")` / `("target")`: the menu's Farm Mode and Target Tracking Toggle jobs, nothing of their own.
- General's Key Bindings section has one row per `KEY_BINDINGS` entry (`Options/Options-General.lua`): the bound key and a Set Key button. `ns:OpenKeyBindings` tries `Settings.KEYBINDINGS_CATEGORY_ID`, then the Settings category list by title, then `KeyBindingFrame`, then prints `KEY_BINDINGS_LOCATION`.
- `Bindings.xml`: root element `<Bindings>`, `category` attribute draws the list section.

### Options Panels

- **Features:** `ns.FEATURES` (`Options/Options-Utilities.lua`) lists every feature once, in the order the root panel's Features section, the panel tree and the menu draw them. Each names its store (`profile` or `global`), setting, menu name, Enable caption and description, and `apply`; `icon` leads its root-panel switch, `block` makes it a menu block, `gate` says whether this character can use it, `opensOptions` names the panel its More Features row opens.
- **Panels,** registered in `ns.RegisterOptionsPanels()` after `AceDB:New` (the Profiles builder reads `ns.db`): the root (intro, Welcome Message, Mini-map Button with Use the Default Tracking Button, Features, Key Bindings, /Commands), then one panel per feature in `ns.FEATURES` order (Farm Mode with its Abilities sub-panel), then Profiles, Feedback & Support, Diagnostic Tools. Names from `ns.OPTIONS_REGISTRY`.
- `Kit.RegisterPanel`, called in tree order, keeps each panel's frame (for `ns.IsOptionsPanelOpen`) and category ID (for the opener) by registry key, so a new panel needs no other list.
- Every feature panel opens with its description, then its switch, then its settings, which hide while it is off.
- **Feature switches:** General's Features section carries every switch, two to a line, each its feature's `icon` then its name alone (`Kit.FeatureSwitches`, which leads a caption with the feature's `icon` when it has one). The same switch, captioned Enable, heads the feature's own panel. Both copies come from `Kit.FeatureSwitch`: one tooltip, one setter (the feature's `apply`, then `ns.RefreshSettings()`).
- A sub-panel nests under its feature's panel: `Kit.RegisterPanel`'s fourth argument names the parent's registry key, and the kit nests by the category ID it captured for it. Its title names the parent (`Kit.SubPanelTitle`: "Farm Mode > Abilities"); the tree label is the plain name. Nothing on it hides while the feature is off.
- The opener (Options-Kit) takes an `ns.OPTIONS_REGISTRY` key (`ns:OpenOptionsPanel("FreePlacement")`) and opens that panel by the category ID captured at registration; no key opens the root. `AceConfigDialog:Open` only when `AddToBlizOptions` returned no category ID.
- **Rows** come from Options-Kit, which owns the grid (`Kit.ROW_WIDTH`, `Kit.LABEL_WIDTH`, `Kit.CONTROL_WIDTH` and the rest). Persistent Tracking's overrides, Farm Mode's Silence and Zoom, and General's Use the Default Tracking Button are `Kit.SubToggleRow`s (that last one sits under Enable Mini-map Button but works on its own, so it never grays with it); Cycle Speed and Free Placement's Icon Shape and Icon Size are `Kit.SubLabelRow`s; Icon Position is a `Kit.SubRow` so its Reset button keeps its name. The Key Bindings rows are `Kit.Row`s led by a `Kit.Label` at the label width, so each key starts in the control column.
- **Status lines:** `Kit.StatusLine(getText, order)` is a silver line that shows only while something elsewhere changes what the page does (`getText` returns nil to hide it); `ns.OptionsStatusName` golds the feature name inside it. Used on Farm Mode > Abilities while Farm Mode is off, and under General's Enable Mini-map Button while the character knows no tracking ability (`ns.HasTrackingAbility`, the button stays hidden) or Free Placement Mode is on.
- **Example:** `Kit.Example(order, hidden, getLines)`: spacer, the silver Example label, then the line (or lines, a blank line apart) indented as a sub-option, redrawn every draw.
- Cycle Speed's dropdown needs `CYCLE_SORTING`, or "10" sorts before "2". Its `get` shows the default for a stored value that isn't a choice, while the ticker keeps the stored one.
- Every class sees every option (profiles can be shared); only flavor-missing data hides a row.

### Localization

- `enUS.lua` is the source; `07 - Localization Review.md` owns the other ten files.
- Keys reached indirectly, which a search for `L["` reports as unused: `MSG_FORMAT_*` (`mapping.formatKey`), `OPTIONS_OUTPUT_CHANNEL1` (`labelKey`), every `FARM_PAUSED_*` (returned by `ns.GetFarmPauseReason`), `EMPTY_CYCLE_MESSAGES`, the `name`/`caption`/`desc` keys in `ns.FEATURES`, the `KEY_BINDINGS` table in `Options/Options-General.lua`, `PARAGRAPHS` and `LINKS` in `Options/Options-Feedback-Support.lua`.
- `SAMPLE_EXAMPLE` is a bare label, handed to Options-Kit through `Kit.SetText` with `LOADING_ITEM`, `CHAT_OPTIONS_IN_COMBAT` and `OPTIONS_RESET`; the kit strips any trailing colon, ASCII or full-width, a translation adds.
- `HANDOVER_*` keys are read only by Handover-Kit, which carries an English fallback for each; they fill `{old}` and `{new}` tokens, not `%s`.
- `MATCH_*` must equal what the client prints, or herb and ore detection silently stops in that locale (README-Notes → Typed herb and ore match words).
- Creature types are matched by ID and never named; Automatic Target Tracking has no keys.
- Not localized: `ns.DiagnosticsStrings`, `ns.OPTIONS_REGISTRY`, `Bindings.xml`'s `category`.

### Diagnostics

- `Diagnostics/Diagnostics-Kit.lua` is the whole framework: panel, runner, Event Log, Taint Log and every shared report. It knows nothing of the add-on beyond common `ns` names and the manifests; its header lists every manifest key it reads.
- `Diagnostics/Manifests.lua` holds the add-on's surface: `ns.DIAGNOSTIC_API_CHECKS` (both halves of every compatibility pair, so a `[FAIL]` names the branch taken, plus the menu's own reads: cursor, `UISpecialFrames`, Shift, and Handover-Kit's calls; the kit adds rows for its own and Validate Data's reads), the five Settings reports in `ns.DIAGNOSTIC_REPORTS_OWN.settings` (Player & Spell, Persistent Tracking, Farm Mode, Come & Get It, Display), `ns.DIAGNOSTIC_NAME_LOOKUPS`, `ns.DIAGNOSTIC_DATA_SOURCES` and `ns.DIAGNOSTIC_MESSAGE_EVENTS`.
- `Diagnostics/Message-Length-Come-and-Get-It.lua` adds the one `ns.DIAGNOSTIC_REPORTS_OWN.localization` report: each callout built through `ns:BuildAnnounceMessage` with the client's longest map name, against `ns.CHAT_MESSAGE_MAX_LENGTH`.
- Probes read through the features' own accessors, and print every `ns.CanCast()` condition (`AddCanCastLine`) and the secret restrictions in force. The Persistent Tracking and Farm Mode reports print each binding's key, and the Farm Mode report prints `farmPauseForWindows` beside the window hold and names the windows open; the Display report checks the menu is loaded and wired to the launcher (`ns.HandleMenuClick`), and that Escape closes it.
- File-local state reaches the reports only through read-only getters beside it: `ns.GetRecastPendingState` and `ns.GetFlightRestoreState` (Persistent Tracking report), `ns.GetCycleMutedValue`, `ns.GetFarmTickerState` and `ns.GetExtraBlockingFrames` (Farm Mode), `ns.GetLastAnnounceTime` (Come & Get It, against `ns.ANNOUNCE_COOLDOWN`), `ns.IsBlizzardTrackingHooked` (Display). The Farm Mode report also prints `ns.KnowsFarmCycle()` (whether the menu shows its block), the zone hold, `ns.CanFarmCast()` and every saved `farmPause*` key, as saved (the switches show the opposite).
- Data sources: one entry per data file label (`Spells`, `Zones`, `Game-IDs`). The Game-IDs entry names `SAMPLE_HERB_ITEM_ID` directly: the kit's `CollectIds` reads a number as a one-row table keyed by its constant's name.
- Event log: both firehoses, `UI_ERROR_MESSAGE` and `GET_ITEM_INFO_RECEIVED`, are in `ns.DIAGNOSTIC_MESSAGE_EVENTS`. The kit's `ns:SuppressUncorrelatedMessage` logs a firing in full when its event's `correlates` function accepts it (`ns.MatchError` for an error, `ns.SAMPLE_HERB_ITEM_ID` for an item load), and folds the rest into per-ID counters.
- `Tests/Run.lua` loads the kit and both of the add-on's files against a stub `ns`, so it exercises the real `correlates` functions.

## Files That Change Together

- **New tracking spell:** a `ns.TRACKING_SPELLS` row in each `Data/{Game}/Spells-{Game}.lua` whose client has it; optionally `ns.FARM_CYCLE_DEFAULTS` (reaches existing characters), a `ns.CREATURE_TYPE_DATA` candidate, `ns.CAT_FORM_ONLY` in `Features/Utilities.lua`, a `ns.FARM_ABILITY_CLASSES` row for a new class source (and `ns.CLASS_COLORS` past Mists); `SENTENCE_SPELL_KEYS` in `Diagnostics/Manifests.lua` only if one of our sentences names it (Game Names lists every other tracking spell on its own).
- **New feature:** an `ns.FEATURES` row (`block` or not, `opensOptions` if its settings need the panel); its `ns.DATABASE_DEFAULTS` key; its panel builder, an `ns.OPTIONS_REGISTRY` key and a `Kit.RegisterPanel` call in feature order; a `Kit.FeatureBlock` call in `BuildMainEntries` when `block` (without it, `Kit.MoreFeatures` picks it up); `Locales/enUS.lua`; a context report.
- **New Farm Mode condition:** `ns.MOVEMENT_STATE_TOGGLES`, `ns.MOVEMENT_STATE_CLASS`, `ns.CLASS_STATE_ORDER` (`Data/Data.lua`); `ns.MOVEMENT_BUFF_SPELLS` rows per folder; buff set, `MOVEMENT_STATE_BUFFS`, `ScanMovementBuffs` (and its last-scan values), `ComputePlayerStates` (`Features/Utilities.lua`); the toggle default; `FOOT_REASONS`, `STATE_OFF_REASONS`, `STATE_NAMED_REASONS` (`Features/Farm-Pause-Reporting.lua`); the reason keys and option strings in `Locales/enUS.lua`; a `ConditionToggle` (`Options/Options-Farm-Mode.lua`); a `Condition` row in `MovementRows` (`Features/Minimap-Menu.lua`); the Farm Mode Context report.
- **New Safety Conditionals switch:** a `farmPause*` profile default (true = pauses) in `ns.DATABASE_DEFAULTS`; its check in the tick, `ns.GetFarmZoneHold` or `ns.CanFarmCast`; the matching pause reason gated on the same key in `ns.GetFarmPauseReason`; a `PauseToggle` (`Options/Options-Farm-Mode.lua`); a `FARM_PAUSES` row (`Features/Minimap-Menu.lua`); its `OPTIONS_FARM_ALLOW_*` caption and `_DESCRIPTION` in `Locales/enUS.lua`; the Farm Mode Context report's pauses line.
- **New pause reason:** the key in `Locales/enUS.lua`; its place in `ns.GetFarmPauseReason`; the matching tick hold or `ns.CanCast()` condition; a new `ns.CanCast()` condition also in `ns.CanFarmCast()` and `AddCanCastLine`.
- **New setting:** `ns.DATABASE_DEFAULTS` key in the right scope; the panel widget, its `set` ending in `ns.RefreshSettings()`; `ns:ApplyProfile` if applied imperatively; `ns.InvalidateFarmCache()`/`ns.TryRecastPersistent()` in its `set` if it changes the cycle or the resolver; the feature's menu flyout, with the same side effects; `Locales/enUS.lua`; the feature's context report; a migration if it reshapes an existing key.
- **New key binding:** a `<Binding>` in `Bindings.xml`; its global function and `BINDING_NAME_*` in `Features/Key-Bindings.lua` (a menu row's job goes in `JOBS`, `Features/Minimap-Menu.lua`, and both call `ns.RunMenuJob`); both names in `.luacheckrc`'s globals; a `KEY_BINDINGS` row in `Options/Options-General.lua`; its `BINDING_*` and description keys in `Locales/enUS.lua`; its key in the feature's context report.
- **New registered event:** `ns.EVENT_NAMES` (and `UNIT_FILTERED_EVENTS` if unit-scoped) and an `OnEvent` branch in `Features/Core.lua`; a firehose goes in `ns.DIAGNOSTIC_EVENT_EXCLUDE`, or in `ns.DIAGNOSTIC_MESSAGE_EVENTS` with a `correlates` function (`Diagnostics/Manifests.lua`).
- **New diagnostics report:** a row in `ns.DIAGNOSTIC_REPORTS_OWN` under its tab, with an `id` no kit report uses (a repeat errors the panel); a read-only getter beside any file-local state it prints.
- **New `ns` table or WoW global a Diagnostics file reads at load:** a stub for it in `Tests/Run.lua`'s `ns` or `sandbox`, or the offline tests error before the first check.
- **New Come & Get It node type:** an error-name constant in `Data/Data.lua` or a `MATCH_*` key; an entry in `ERROR_STRING_MAPPING` or `SKILL_MAPPING`; its `MSG_FORMAT_*` body; the Come & Get It Context report, `ns.DIAGNOSTIC_NAME_LOOKUPS` for a new error name, and Message Length's `CALLOUT_KEYS` (`Diagnostics/Message-Length-Come-and-Get-It.lua`).
- **New output channel:** one `ns.OUTPUT_CHANNELS` row (`key` never renamed; `labelGlobal` and `prefixGlobal` checked on every client, or a `labelKey` in `Locales/enUS.lua`); the dropdown, Example line and Game Names pick it up on their own.
- **New data table or file:** the same file in all seven `Data/{Game}/` folders, keeping the Vanilla and Discovery guards; a new file in every TOC's data block; an entry in `ns.DIAGNOSTIC_DATA_SOURCES`.
- **New options panel:** an `ns.OPTIONS_REGISTRY` key, a `Kit.RegisterPanel` call in `ns.RegisterOptionsPanels`, in tree order, and its file in every TOC's Options block.

## Saved Variables

- `TrackingEyeDB`: the one SavedVariables table, owned by AceDB-3.0, read through `ns.db`.
- **Model: Per-Character.** `AceDB:New` omits the third argument; each character gets its own profile, because the pick and the cycled abilities differ per character. **Reset Profile clears that character's tracking pick and per-character feature settings only**; `global` survives.
    - `profile`: Persistent Tracking and its overrides, Farm Mode (toggle, interval, Movement and Safety Conditionals, ability map, persistent entry, sound mute), Automatic Target Tracking.
    - `global`: presentation (LibDBIcon `minimap`, Free Placement and `freePos`, welcome, the Blizzard button takeover), Zoom Mini-map Out (it changes the shared mini-map), Come & Get It (toggle, output channel), and `handover.ComeAndGetIt`, Handover-Kit's copy of the old add-on's table and its done marks (no default; the kit creates it).
- `ns.FEATURES` records each feature's scope in `store`; the feature switches and the More Features rows read it from there.
- **Seeding:** none in the Style Guide's list sense. `farmCycleSpells` is a settings map whose default is `ns.FARM_CYCLE_DEFAULTS`: AceDB fills any missing key at every load, so an added default reaches every character that never saved one, and only an explicit `false` survives.
- No defaults on purpose: `selectedSpellId` (nil means nothing picked) and `freePos`.
- Runtime only, never saved: `ns.state` and `ns.diagnostics`.
- `PruneOtherClientCharacters` runs right after `AceDB:New`, then `TakeOverComeAndGetIt` (Style Guide → Other-Client Characters, Retired Add-ons).

## Pitfalls & Why

- **Trusting the tracking mirror**: on Classic Era it lags by minutes and nil doubles as "nothing tracked". Compare against `lastCastSpell`, read the mirror only as "provably up", and leave login to the grace window.
- **A second tracking reader**: deciding from `MiniMapTrackingIcon`, `GetTrackingTexture` or `C_Minimap` outside `ns.GetActiveTrackingSpell()` resurrects cleared icons and poisons `lastCastSpell` through the adopt branch. The poller and the Player & Spell report read raw but decide nothing.
- **Recording a cast before confirmation**: `ns.CastTracking` must never write `lastCastSpell`; a silent failure would suppress its own retry.
- **Persisting `lastCastSpell`**: every caller would think tracking is up at login and skip every cast.
- **Swallowing a temporary bail in `TryRecastPersistent`**: on Era no further event may come, so Persistent Tracking stops until the next login. Reschedule or park.
- **Switching Persistent Tracking on by writing `persistentTracking`**: nothing casts until the next event. Go through `ns.SetPersistentTracking`.
- **Casting inside the shapeshift GCD**: fails silently; keep the `ns.ScheduleEventRecast` delay after `UPDATE_SHAPESHIFT_FORM`.
- **`ClearAllTracking`**: also clears Blizzard's quest and target filters. Use `ns.CancelActiveTracking()`.
- **Bare secret-capable reads**: an aura read in WoW Forever combat throws. Use the `Features/Utilities.lua` accessors, in Diagnostics too.
- **A completeness test on the texture map**: rebuilds the whole map on every miss. Only the dirty flag rebuilds it.
- **Wiring a movement state into only some tables**: detection works while the on-foot reason never names it. Follow *Files That Change Together*.
- **Cat Form tracking outside Cat Form or in the creature-type map**: every cycle step would be a failing cast, and a hunt could land on it.
- **Building a pause reason from fragments**: untranslatable. One precomposed key per combination.
- **Reporting the own menu as a pause reason**: opening the menu to read Farm Mode Status would always read "paused" and name the menu instead of the cause. It stays a tick hold only.
- **Moving the tick's hold checks above the Farm-Mode-off stop**: every tick sweeps `UIPanelWindows` and the tooltip for a feature that is off.
- **Caching the options-open state or using `IsShown()`**: closing Settings hides the window, not the canvas, so Farm Mode stays paused until a reload.
- **A settings write that skips `ns.RefreshSettings()`**: the menu and any open panel keep the old value until reopened.
- **Moving Clear Tracking out of the main menu**: Right-Click stops working. The kit matches a button click only against main-menu entries carrying `click`.
- **Letting Shift + Left-Click through `ns.HandleLauncherClick`**: the kit treats it as Left-Click, so the button would grow a Shift click the menu never names.
- **A key binding with its own copy of a menu row's job**: the binding and the row drift apart. Put the job in `JOBS` and call `ns.RunMenuJob`.
- **A countdown or Next Switch row in Farm Mode's flyout**: the cycle holds while the menu is open, so it would never come true.
- **Cycle Speed limits typed anywhere but `ns.FARM_INTERVAL_*`**: the speed flyout and the dropdown disagree, and a stored value off the dropdown's choices shows blank there.
- **Changing `ns.FARM_INTERVAL_STEP` off a half second**: the dropdown's choices and `FLYOUTS.speed` loop between `MIN * 2` and `MAX * 2` half-seconds (in opposite directions) times the step, so both lists come out wrong. Rewrite both loops with it.
- **Checking `ns.IsBlockingWindowOpen` for a hold or a reason**: it ignores Safety Conditionals' While a Window Is Open. Ask `ns.IsFarmHeldByWindow`.
- **Reading a `farmPause*` key as the switch's state**: the key saves whether Farm Mode pauses; the switch shows the opposite. A getter or menu row that skips the `not` shows every switch flipped.
- **A new `ns.CanCast()` condition missing from `ns.CanFarmCast()`**: the cycle and the Cycle binding cast through the copy, never `ns.CanCast()`. Add it to both. The missing flight check is the one deliberate gap: the tick already never farms on a taxi, and a key press is the player's own choice.
- **Gating a hold without its pause reason, or the reverse**: Farm Mode Status names a pause the cycle isn't holding for, or holds silently. Each `farmPause*` key gates both.
- **Sharing Farm Mode's zone holds with Automatic Target Tracking**: a Safety Conditionals switch would start deciding when a hunt ends. Its rule is `ns.IsOutInTheWorld()` alone, and a hunt carries into an instance.
- **Arming the cycle mute before the cast**: mutes sound for a cast that never happened. Cast first, arm second.
- **Relying on the mute's timer**: `Sound_EnableSFX` outlives the session; keep the logout and switch-off restores and the `pcall`.
- **`LibDBIcon:SetButtonIcon` for the icon fit**: its `ResetButtonIcon` errors when another add-on replaced the icon. Size `button.icon` directly.
- **Naming the free frame**: `layout-local.txt` overrides `freePos` with a cached per-character position.
- **Saving the free frame from `GetPoint()` or while hidden**: writes a drifted, account-wide `freePos`. Round-trip through the two helpers; keep the `IsShown()` guard on the logout save.
- **Letting a hunt write `selectedSpellId`**: a passing target would replace the pick and the login catch-up would bring it back in town.
- **Queueing a combat-dropped hunt or draft**: it would fire late, and the draft would steal focus as the fight ends.
- **Keying herb or mine on the error ID, or merging the two mapping tables**: both share one error whose number differs by client; a merged table tests `ERR_ITEM_LOCKED` against message text.
- **Making `ns.MatchError` file-local**: the event-log filter classifies with it; every node error would fold into the spam counters.
- **A `ns.DIAGNOSTIC_MESSAGE_EVENTS` row without a `correlates` function**: every firing folds into the counters, signal included.
- **Loosening the compose guards**: `0, 0` is a valid vector where the map can't place the player; `GameTooltipTextLeft1` keeps stale text; bag lockboxes raise the chest error.
- **Trimming an over-long draft**: a byte cut splits multi-byte characters. Warn, keep it whole, measure without the command.
- **Renaming an output channel key**: the key is saved; existing players fall back to Local.
- **Storing `nil` to untick a `farmCycleSpells` entry**: AceDB re-adds a default-true key at login. Write `false`, as both the panel and the menu do.
- **Expecting a new `ns.FARM_CYCLE_DEFAULTS` entry to reach only new characters**: it reaches every map without the key; say so in release notes.
- **An imperatively applied setting missing from `ns:ApplyProfile`**: stale after a profile switch until `/reload`.
- **Opening options by name**: AceConfigDialog aliases the name only on clients without `C_SettingsUtil.OpenSettingsPanel`; elsewhere the lookup is nil and the panel floats. Route by the captured category ID.
- **Nesting a sub-panel by its parent's name**: AceConfigDialog maps only root names to IDs. Pass the parent's registry key to `Kit.RegisterPanel`, after the parent's own registration.
- **Mutating `ns.BuildProfilesOptions()`'s table**: AceDBOptions shares `args` across every database, so the change leaks into every Ace3 add-on's Profiles panel.
- **Reusing a retired locale key**: its stale translations win over the English fallback.
- **An unsuffixed `TrackingEye.toc`, or `Bindings.xml` in a TOC**: the first loads under the wrong flavor; the second makes the UI parser reject the binding.
- **Adding a Wrath or Mainline TOC without touching `.pkgmeta`**: both data folders are in its ignore list, so the release would ship a TOC whose data files were stripped.
- **Editing a Common-Core shared file or a kit copy here** (`Features/Menu-Kit.lua`, `Menu-Arrow.tga`, `Menu-Plate.tga`, `Options/Options-Kit.lua`, `Features/Handover-Kit.lua`, `Diagnostics/Diagnostics-Kit.lua`): CI fails the drift. Change Common-Core's kit and sync. Only `ISSUE_TEMPLATE/config.yml` is this add-on's own.
- **Tuning the menu's close delays, gaps or placement here**: they live in the kit, which CI checks byte for byte. Change Common-Core's Menu-Kit.
- **Renaming *Restricted Zones* here**: `Features/Core.lua` cites it by name.
- **Giving a menu row a `tooltip`**: Menu-Kit v2 draws none, so the text never shows. Put it on a line in the menu, as the Cat Form note and the Safety Conditionals description are.
- **Changing `COME_AND_GET_IT_DEFAULTS` to match Tracking Eye**: it stands for the old add-on's own defaults, which its saved table left out; a player who kept the old default output would be read wrong.
- **Adding an `applyProfile` or a `MIGRATION` tag to the handover**: every Come & Get It setting is account-wide, and a player can install the old add-on at any time, so the handover never expires.
- **Dropping `ComeAndGetIt` from a TOC's `## OptionalDeps`**: the old table may load after ours, and the handover finds nothing to copy.
