local L = LibStub("AceLocale-3.0"):NewLocale("TrackingEye", "deDE")
if not L then
	return
end

L["ADDON_TITLE"] = "Tracking Eye" -- Full Name
L["ADDON_SHORT_NAME"] = "Tracking Eye" -- Short Name

--------------------------------------------------------------------------------
-- Printed Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Version %s. Einstellungen (einschließlich der Option, diese Nachricht zu deaktivieren) findet Ihr unter Optionen > Addons > Tracking Eye. Gefällt Euch dieses Add-on? Erzählt einem Freund davon, favorisiert es auf CurseForge oder gebt ihm auf GitHub einen Star. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Aus Sicherheitsgründen kann die Optionsoberfläche im Kampf nicht geöffnet werden."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Aus Sicherheitsgründen kann die Liste der Tastaturbelegungen im Kampf nicht geöffnet werden."
L["KEY_BINDINGS_LOCATION"] = "Öffnet das Spielmenü, dann %s, dann %s, und sucht den Abschnitt Tracking Eye."

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Handover-Kit's popups. {old} is Come & Get It, {new} is Tracking Eye and
    {keys} is Ctrl+C or Cmd+C; keep each {word} as written, in any order.
]]

L["HANDOVER_TAKEN_OVER"] =
	"{old} ist jetzt ein Teil von {new}. Alle Eure Einstellungen wurden übernommen, und {old} wurde deaktiviert."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ist jetzt ein Teil von {new} und wurde deshalb erneut deaktiviert."
L["HANDOVER_RELOAD"] = "Jetzt neu laden, um abzuschließen?"
L["HANDOVER_RELOAD_NOW"] = "Jetzt neu laden"
L["HANDOVER_LATER"] = "Später"
L["HANDOVER_INSTALL"] = "{old} ist jetzt ein Teil von {new}. Installiert {new}, um weiterhin Updates zu erhalten."
L["HANDOVER_COPY_HINT"] = "Drückt {keys}, um den Link zu kopieren."
L["HANDOVER_OKAY"] = "Okay"

--------------------------------------------------------------------------------
-- Feature Names
--------------------------------------------------------------------------------

L["PERSISTENT_TRACKING"] = "Dauerhafte Aufspürung"
L["TARGET_TRACKING"] = "Automatische Zielaufspürung"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["FARM_STATUS"] = "Farming-Modus-Status"
L["FARM_STATUS_ACTIVE"] = "Aktiv"
L["FARM_STATUS_PAUSED"] = "Pausiert"
L["MENU_TRACKING_NOW"] = "Aktuelle Aufspürung"
L["MENU_TRACKING_NONE"] = "Nichts"
L["MENU_CYCLE_EVERY"] = "Alle %s Sekunden"

L["FARM_PAUSED_DEAD"] = "Ihr seid tot."
L["FARM_PAUSED_TAXI"] = "Auf einer Flugroute."
L["FARM_PAUSED_INSTANCE"] = "In einer Instanz."
L["FARM_PAUSED_RESTING"] = "In einer Stadt oder einem Gasthaus."
L["FARM_PAUSED_NO_ABILITIES"] = "Es sind keine Farming-Modus-Fähigkeiten angekreuzt."
L["FARM_PAUSED_NOT_LEARNED"] = "Ihr beherrscht keine Eurer angekreuzten Farming-Modus-Fähigkeiten."
L["FARM_PAUSED_CAT_FORM_NAMED"] = "Die Aufspürung der Klasse %s wechselt nur in %s."
L["FARM_PAUSED_NO_STATES"] = "Es sind keine Bewegungsbedingungen angekreuzt."
L["FARM_PAUSED_NOT_MOUNTED"] = "Nicht beritten."
L["FARM_PAUSED_NOT_TRAVEL"] = "Nicht in einer Reisegestalt."
L["FARM_PAUSED_NOT_ASPECT_NAMED"] = "%s nicht aktiv."
L["FARM_PAUSED_NOT_GHOST_WOLF_NAMED"] = "Nicht als %s unterwegs."
L["FARM_PAUSED_NOT_MOUNTED_TRAVEL"] = "Weder beritten noch in einer Reisegestalt."
L["FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED"] = "Weder beritten noch mit %s."
L["FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED"] = "Weder beritten noch als %s."
L["FARM_PAUSED_MOUNTED_OFF"] = "Der Farming-Modus ist nicht fürs Reiten eingestellt."
L["FARM_PAUSED_TRAVEL_OFF"] = "Der Farming-Modus ist nicht für Reisegestalten eingestellt."
L["FARM_PAUSED_ASPECT_OFF_NAMED"] = "Der Farming-Modus ist nicht für %s eingestellt."
L["FARM_PAUSED_GHOST_WOLF_OFF_NAMED"] = "Der Farming-Modus ist nicht für %s eingestellt."
L["FARM_PAUSED_COMBAT"] = "Im Kampf."
L["FARM_PAUSED_CASTING"] = "Beim Zaubern."
L["FARM_PAUSED_STEALTHED"] = "Getarnt."
L["FARM_PAUSED_LOOTING"] = "Das Beutefenster ist geöffnet."
L["FARM_PAUSED_CURSOR"] = "Ihr habt etwas am Mauszeiger."
L["FARM_PAUSED_OPTIONS"] = "Die Optionsoberfläche ist geöffnet."
L["FARM_PAUSED_WINDOW"] = "Ein Fenster ist geöffnet."
L["FARM_PAUSED_TOOLTIP"] = "Ihr lest einen Tooltip."
L["FARM_PAUSED_TARGET"] = "Ihr habt etwas im Ziel, das Ihr angreifen könnt."
L["FARM_PAUSED_STANDING_STILL"] = "Ihr steht still."

L["CLEAR_TRACKING"] = "Aufspürung löschen"

L["MENU_ON"] = "An"
L["MENU_OFF"] = "Aus"
L["MENU_PERSISTENT_DESCRIPTION"] =
	"Bringt Eure Aufspürung nach dem Tod, einem Gestaltwechsel oder einem Zonenwechsel zurück."
L["MENU_FARM_DESCRIPTION"] = "Wechselt unterwegs zwischen Euren Aufspürungsfähigkeiten."
L["MENU_FARM_PAUSED_REASON"] = "Pausegrund: %s"
L["MENU_TARGET_DESCRIPTION"] = "Spürt die Art jeder Kreatur auf, die Ihr anvisiert."
L["MENU_TARGET_NOTE"] = "Funktioniert möglicherweise nicht in allen Instanzen."
L["MENU_TOGGLE"] = "Umschalten"
L["MENU_CLICK_RIGHT"] = "Rechtsklick"
L["MENU_MORE_FEATURES"] = "Weitere Funktionen"
L["MENU_MORE"] = "%d weitere"
L["MENU_FEATURE_COUNT_ON"] = "%d an"
L["MENU_FEATURE_COUNT_OFF"] = "%d aus"

L["MENU_OPTIONS"] = "Tracking Eye-Optionen"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_CYCLE_FARM_ABILITY"] = "Farming-Modus-Fähigkeit wechseln"
L["BINDING_TOGGLE_FARM_MODE"] = "Farming-Modus ein/aus"
L["BINDING_TOGGLE_TARGET_TRACKING"] = "Automatische Zielaufspürung ein/aus"
L["BINDING_NOTHING_TO_CYCLE"] =
	"Es sind keine Farming-Modus-Fähigkeiten angekreuzt. Kreuzt welche unter Optionen > Addons > Tracking Eye > Farming-Modus > Fähigkeiten an."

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
	"Aufspürungsmenü an der Minikarte und automatischer Wechsler für das Sammeln von Kräutern und Erz. Wechselt beim Farmen zwischen Kräutersuche und Mineraliensuche, stellt die Aufspürung nach dem Tod wieder her und spürt beim Questen anvisierte Kreaturen auf. Unterstützt jede Aufspürungsfähigkeit. Verpasst nie wieder ein Vorkommen."
L["OPTIONS_ENABLE_WELCOME"] = "Begrüßungsnachricht aktivieren"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Gibt im Chat eine einzeilige Begrüßung aus, wenn Tracking Eye geladen wird."
L["OPTIONS_ENABLE_MINIMAP"] = "Minikarten-Button aktivieren"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Auch mit ausgeblendetem Button läuft alles weiter."
L["OPTIONS_MINIMAP_NO_TRACKING"] =
	"Dieser Charakter kennt noch keine Aufspürungsfähigkeit, deshalb bleibt der Minikarten-Button verborgen. Er erscheint, sobald Ihr eine erlernt."
L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"] =
	"%s ist an, daher nimmt sein Symbol den Platz des Buttons ein. Der Schalter befindet sich auf der Seite %s."
L["OPTIONS_HOOK_BLIZZARD"] = "Standard-Aufspürungsbutton verwenden"
L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"] =
	"Der Standard-Aufspürungsbutton öffnet ebenfalls das Tracking Eye-Menü. Lasst die Option aus, wenn ein anderes Add-on diesen Button bereits nutzt."
L["OPTIONS_FEATURES_HEADER"] = "Funktionen"

-- Key Bindings

L["OPTIONS_KEYBINDS"] = "Tastaturbelegung"
L["OPTIONS_KEY_SET"] = "Taste belegen"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Öffnet die Liste der Tastaturbelegungen des Spiels, in der Tracking Eye einen eigenen Abschnitt hat."
L["OPTIONS_KEYBINDS_DESCRIPTION"] =
	"Springt mit einer Taste zur nächsten Aufspürungsfähigkeit, auch bei ausgeschaltetem Farming-Modus."
L["OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION"] =
	"Schaltet den Farming-Modus ein oder aus, ohne das Minikartenmenü zu öffnen."
L["OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION"] =
	"Schaltet die Automatische Zielaufspürung ein oder aus, ohne das Minikartenmenü zu öffnen."

-- Slash Commands

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/te"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Öffnet die Optionsoberfläche für dieses Add-on."

-- Persistent Tracking

L["OPTIONS_PERSISTENT_DESCRIPTION"] =
	"Verliert nie wieder Eure Aufspürung. Sie kehrt nach dem Tod, einem Gestaltwechsel oder einem Zonenwechsel sofort zurück."
L["OPTIONS_ENABLE_PERSISTENT"] = "Dauerhafte Aufspürung aktivieren"
L["OPTIONS_ENABLE_PERSISTENT_DESCRIPTION"] =
	"Wartet, bis Ihr den Kampf verlasst, und kostet Euch so nie eine globale Abklingzeit mitten im Gefecht."
L["OPTIONS_FISHING_POLE_FISH_NAMED"] = "%s, wenn Ihr %s anlegt"
L["OPTIONS_FISHING_POLE_FISH_DESCRIPTION"] = "Eure eigene Wahl kehrt zurück, sobald Ihr die Angel wieder ablegt."
L["OPTIONS_CAT_FORM_HUMANOIDS_NAMED"] = "%s: %s beim Wechsel in %s"
L["OPTIONS_CAT_FORM_HUMANOIDS_STEALTH_DESCRIPTION"] =
	"Wartet, bis Ihr nicht mehr getarnt seid, und Eure eigene Wahl kehrt zurück, sobald Ihr die Gestalt verlasst."
L["OPTIONS_BATTLEGROUND_HUMANOIDS_NAMED"] = "%s: %s auf Schlachtfeldern"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_DESCRIPTION"] =
	"Arenen zählen auch, und Eure eigene Wahl kehrt zurück, sobald Ihr sie verlasst."

-- Automatic Target Tracking

L["OPTIONS_TARGET_TRACKING_DESCRIPTION"] =
	"Visiert eine Kreatur an, und alle ihrer Art leuchten auf Eurer Minikarte auf. Ideal zum Questen!"
L["OPTIONS_ENABLE_TARGET_TRACKING"] = "Automatische Zielaufspürung aktivieren"
L["OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION"] =
	"Wechselt nie im Kampf, damit Adds Eure Aufspürung nicht kapern. Auch das Plündern einer Leiche löst keinen Wechsel aus."

-- Free Placement Mode

L["PLACEMENT_MODE"] = "Freie Platzierung"
L["OPTIONS_PLACEMENT_DESCRIPTION"] =
	"Volle Minikarte? Holt das Aufspürungssymbol herunter und parkt es an einer beliebigen Stelle Eures Bildschirms."
L["OPTIONS_ENABLE_FREE"] = "Freie Platzierung aktivieren"
L["OPTIONS_ENABLE_FREE_DESCRIPTION"] =
	"Seine Position gilt für alle Eure Charaktere und hält Neuladen und Änderungen der Interface-Skalierung stand."
L["OPTIONS_ICON_SHAPE"] = "Symbolform"
L["OPTIONS_ICON_SHAPE_DESCRIPTION"] = "Kreis passt zur Minikarte; Quadrat sitzt sauber neben Euren Aktionstasten."
L["OPTIONS_SHAPE_CIRCLE"] = "Kreis"
L["OPTIONS_SHAPE_SQUARE"] = "Quadrat"
L["OPTIONS_ICON_SCALE"] = "Symbolgröße"
L["OPTIONS_ICON_SCALE_DESCRIPTION"] = "Skaliert an Ort und Stelle, sodass das Symbol seinen Platz behält."
L["OPTIONS_ICON_POSITION"] = "Symbolposition"
L["OPTIONS_RESET"] = "Zurücksetzen"
L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"] = "Setzt das Symbol zurück in die Mitte Eures Bildschirms."

-- Farm Mode

L["TAB_FARM_MODE"] = "Farming-Modus"
L["OPTIONS_FARM_MODE_DESCRIPTION"] =
	"Kräuter und Erz auf derselben Minikarte. Der Farming-Modus wechselt unterwegs zwischen Euren Aufspürungsfähigkeiten, damit Euch kein Vorkommen entgeht."
L["OPTIONS_ENABLE_FARM"] = "Farming-Modus aktivieren"
L["OPTIONS_ENABLE_FARM_DESCRIPTION"] =
	"Pausiert von selbst im Kampf, in Städten und in Instanzen, außer Ihr erlaubt es dort unter Sicherheitsbedingungen. Den Grund nennt Euch der Farming-Modus-Status im Minikartenmenü."
L["OPTIONS_SILENCE_TRACKING_SOUNDS"] = "Zaubergeräusche von Aufspürungsfähigkeiten stummschalten"
L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"] =
	"Nur die Wechsel des Farming-Modus werden stumm. Aufspürung, die Ihr selbst wählt, ist weiterhin zu hören."
L["OPTIONS_ZOOM_MINIMAP_OUT"] = "Minikarte herauszoomen"
L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"] =
	"Ganz herausgezoomt zeigt die Minikarte aufgespürte Vorkommen aus viel größerer Entfernung."
L["OPTIONS_FARM_ALLOW_WINDOWS"] = "Bei offenem Fenster"
L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"] =
	"Einschalten, um mit offener Weltkarte oder einem anderen offenen Fenster weiter zu wechseln, etwa auf einem zweiten Monitor."
L["OPTIONS_FARM_ALLOW_RESTING"] = "In Städten und Gasthäusern"
L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"] =
	"In Städten und Gasthäusern gibt es nichts zu sammeln. Einschalten, um dort trotzdem weiter zu wechseln."
L["OPTIONS_FARM_ALLOW_DUNGEONS"] = "In Dungeons und Schlachtzügen"
L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"] =
	"Einschalten, um in Dungeons und Schlachtzügen weiter zu wechseln, etwa beim Bergbau in den Schwarzfelstiefen. Die Tiefenbahn zählt auch dazu."
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"] = "Auf Schlachtfeldern und in Arenen"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"] =
	"Einschalten, um auf Schlachtfeldern weiter zu wechseln, etwa für Kräuter und Erz im Alteractal."
L["OPTIONS_FARM_ALLOW_COMBAT"] = "Im Kampf"
L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"] =
	"Jeder Wechsel kostet eine globale Abklingzeit. Einschalten, um auch mitten im Kampf weiter zu wechseln."
L["OPTIONS_FARM_ALLOW_STEALTH"] = "Getarnt"
L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"] =
	"Tarnung dient dazu, unentdeckt zu bleiben. Einschalten, um trotzdem weiter zu wechseln."
L["OPTIONS_FARM_ALLOW_STANDING_STILL"] = "Beim Stillstehen"
L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"] =
	"Stillstehen heißt meist essen, trinken, sammeln oder lesen. Einschalten, um trotzdem weiter zu wechseln; sitzt Ihr, steht Ihr bei einem Zauber auf."
L["OPTIONS_FARM_ALLOW_TARGET"] = "Mit einem Feind im Ziel"
L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"] =
	"Hält den Wechsel an, während Ihr einen Kampf abwägt. Einschalten, um mit einem Feind im Ziel weiter zu wechseln."
L["OPTIONS_FARM_ALLOW_TOOLTIP"] = "Beim Lesen eines Tooltips"
L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"] =
	"Hält den Wechsel an, während Ihr mit der Maus über etwas fahrt, damit kein Zauber mitten beim Lesen ausgelöst wird. Einschalten, um weiter zu wechseln."
L["OPTIONS_FARM_MOVEMENT_CONDITIONS"] = "Bewegungsbedingungen"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"] =
	"Farmt, wie Ihr wollt, ob beritten, zu Fuß oder in der Reisegestalt Eurer Klasse. Der Farming-Modus wechselt in jedem Zustand, den Ihr ankreuzt."
L["OPTIONS_FARM_SAFETY_CONDITIONS"] = "Sicherheitsbedingungen"
L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"] =
	"Der Farming-Modus pausiert bei jedem dieser Punkte von selbst. Schaltet einen ein, um dort weiter zu wechseln."
L["OPTIONS_FARM_MOUNTED"] = "Beritten"
L["OPTIONS_FARM_MOUNTED_DESCRIPTION"] = "Steigt an einem Vorkommen ab, und der Wechsel wartet, während Ihr sammelt."
L["OPTIONS_FARM_NOT_MOUNTED"] = "Nicht beritten"
L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"] =
	"Haltet an, um zu sammeln oder zu essen, und der Wechsel wartet, bis Ihr weiterzieht."
L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"] = "%s: Reisegestalten"
L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"] = "%s zählt auch."
L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"] = "%s und %s zählen auch."
L["OPTIONS_FARM_CLASS_STATE"] = "%s: %s"
L["OPTIONS_FARM_CHEETAH_DESCRIPTION"] = "Wechselt nur, solange Ihr in Bewegung seid, wie bei jeder anderen Bedingung."
L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"] =
	"Praktisch bei Sammelrunden in der Gruppe, wenn alle mit Eurem Tempo mithalten."
L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"] = "Ideal für Sammelrunden vor Eurem ersten Reittier."
L["OPTIONS_CYCLE_SPEED"] = "Wechselgeschwindigkeit"
L["OPTIONS_CYCLE_SPEED_DESCRIPTION"] =
	"Jeder Wechsel kostet eine globale Abklingzeit, also kommt ein langsamerer Wechsel Euren eigenen Zaubern seltener in die Quere."
L["OPTIONS_FARM_ABILITIES"] = "Farming-Modus-Fähigkeiten"
L["TAB_FARM_ABILITIES"] = "Fähigkeiten"
L["OPTIONS_FARM_ABILITIES_DESCRIPTION"] =
	"Kreuzt an, was Ihr finden wollt. Der Farming-Modus wechselt durch jede angekreuzte Fähigkeit, die dieser Charakter beherrscht, und überspringt den Rest."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"%s ist aus, daher werden diese Einstellungen nicht verwendet. Der Schalter befindet sich auf der Seite %s."
L["OPTIONS_FARM_GROUP_GENERAL"] = "Berufe & Volksfähigkeiten"
L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"] = "Wechselt nur in %s, was als Nicht beritten zählt."
L["OPTIONS_FARM_PERSISTENT"] = "Dauerhafte Aufspürungsfähigkeit einbeziehen"
L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"] =
	"Kommt nie doppelt vor, auch wenn sie unten ebenfalls angekreuzt ist. Die Automatische Zielaufspürung setzt stattdessen die Art Eures Ziels ein."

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

L["MATCH_HERB"] = "Kräuterkunde"
L["MATCH_MINE"] = "Bergbau"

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

L["MSG_FORMAT_LOCKED"] = "Hey Schurken! %s bei %s, %s in %s."
L["MSG_FORMAT_HERB"] = "Hey Kräuterkundige! %s bei %s, %s in %s."
L["MSG_FORMAT_MINE"] = "Hey Bergleute! %s bei %s, %s in %s."

L["CHAT_TOO_LONG"] =
	"Diese Meldung ist zu lang für den Chat, daher sendet das Spiel sie nicht. Kürzt sie, bevor Ihr Enter drückt."

-- Options

L["TAB_COME_AND_GET_IT"] = "Come & Get It"
L["OPTIONS_COME_AND_GET_IT_DESCRIPTION"] =
	"Ein Kraut gefunden, das Ihr nicht pflücken könnt, eine Erzader, die Ihr nicht abbauen könnt, oder eine verschlossene Schatztruhe, und kein Schurke in Sicht? Rechtsklickt darauf, und Come & Get It erstellt eine Nachricht, mit der Ihr die Koordinaten teilen oder verbreiten könnt. Ein Held zu sein war noch nie so einfach."
L["OPTIONS_ENABLE_COME_AND_GET_IT"] = "Come & Get It aktivieren"
L["OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION"] =
	"Bleibt im Kampf und in Instanzen still, damit Euch das Chatfenster nie mitten im Gefecht die Tastatur wegschnappt."
L["OPTIONS_OUTPUT_NAME"] = "Standardausgabe"
L["OPTIONS_OUTPUT_DESCRIPTION"] =
	"Gilde erreicht jedes Gildenmitglied, das online ist, egal auf welchem Layer oder in welcher Zone."
L["OPTIONS_OUTPUT_NOTE"] = "%s erreicht nur Spieler auf Eurem Layer."
L["OPTIONS_OUTPUT_CHANNEL1"] = "Lokal (/1)"
L["SAMPLE_EXAMPLE"] = "Beispiel"
L["LOADING_ITEM"] = "Lade ID: %d"

--------------------------------------------------------------------------------
-- Feedback & Support
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Helft Tracking Eye beim Stufenaufstieg"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Dieses Add-on wurde von Spielern entwickelt, die dieses Spiel lieben und es für alle so unterhaltsam wie möglich machen wollen. Wir werden nie um Spenden bitten. Die wahre Befriedigung liegt für uns darin, zu wissen, dass unsere Arbeit Euer Spiel ein kleines bisschen besser macht. Wenn das so ist, würden wir uns freuen, davon zu hören!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Hier sind ein paar Möglichkeiten, wie Ihr uns helfen könnt, mehr Spieler zu erreichen."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Feedback geben: Einen Fehler gefunden oder eine Idee? Sagt es uns auf Discord. Euer Feedback hilft uns, das Add-on zu verbessern, und Pull-Requests sind jederzeit willkommen."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Einem Freund davon erzählen: Kennt Ihr jemanden, dem dieses Add-on gefallen könnte? Erzählt ihm davon. Mundpropaganda hilft mehr Spielern, großartige Add-ons zu entdecken."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Auf CurseForge favorisieren: Öffnet unten den CurseForge-Link, meldet Euch an und klickt auf den Stern unter dem Download-Button. Favoriten helfen mehr Spielern, das Add-on zu entdecken."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Auf GitHub einen Star geben: Öffnet unten den GitHub-Link, meldet Euch an und klickt oben rechts auf Star. Stars helfen dem Projekt, sich für mehr kostenlose Entwicklerwerkzeuge zu qualifizieren."
L["OPTIONS_LEVEL_UP_THANKS"] = "Danke, dass Ihr Euch für Tracking Eye entschieden habt!"

L["OPTIONS_FEEDBACK"] = "Feedback & Unterstützung"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links für Feedback & Unterstützung"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Um einen Link zu kopieren, klickt in sein Feld und drückt dann Strg+A und Strg+C."
L["OPTIONS_VERSION"] = "Version %s"
