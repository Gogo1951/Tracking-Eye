local L = LibStub("AceLocale-3.0"):NewLocale("TrackingEye", "itIT")
if not L then
	return
end

L["ADDON_TITLE"] = "Tracking Eye" -- Full Name
L["ADDON_SHORT_NAME"] = "Tracking Eye" -- Short Name

--------------------------------------------------------------------------------
-- Printed Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Versione %s. Le impostazioni (inclusa l'opzione per disabilitare questo messaggio) si trovano in Opzioni > Add-on > Tracking Eye. Ti piace questo add-on? Parlane a un amico, aggiungilo ai preferiti su CurseForge o dagli una Star su GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Per precauzione, l'Interfaccia Opzioni non può essere aperta durante il combattimento."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Per precauzione, l'elenco delle assegnazioni dei tasti non può essere aperto durante il combattimento."
L["KEY_BINDINGS_LOCATION"] = "Apri il menu di gioco, poi %s, poi %s, e cerca la sezione di Tracking Eye."

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Handover-Kit's popups. {old} is Come & Get It, {new} is Tracking Eye and
    {keys} is Ctrl+C or Cmd+C; keep each {word} as written, in any order.
]]

L["HANDOVER_TAKEN_OVER"] =
	"{old} ora fa parte di {new}. Tutte le tue impostazioni sono state trasferite e {old} è stato disattivato."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ora fa parte di {new}, quindi è stato disattivato di nuovo."
L["HANDOVER_RELOAD"] = "Ricaricare ora per completare?"
L["HANDOVER_RELOAD_NOW"] = "Ricarica ora"
L["HANDOVER_LATER"] = "Più tardi"
L["HANDOVER_INSTALL"] = "{old} ora fa parte di {new}. Installa {new} per continuare a ricevere aggiornamenti."
L["HANDOVER_COPY_HINT"] = "Premi {keys} per copiare il link."
L["HANDOVER_OKAY"] = "Ok"

--------------------------------------------------------------------------------
-- Feature Names
--------------------------------------------------------------------------------

L["PERSISTENT_TRACKING"] = "Tracciamento Persistente"
L["TARGET_TRACKING"] = "Tracciamento Automatico del Bersaglio"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["FARM_STATUS"] = "Stato della Modalità Raccolta"
L["FARM_STATUS_ACTIVE"] = "Attiva"
L["FARM_STATUS_PAUSED"] = "In pausa"
L["MENU_TRACKING_NOW"] = "Tracciamento Attuale"
L["MENU_TRACKING_NONE"] = "Niente"
L["MENU_CYCLE_EVERY"] = "Ogni %s Secondi"

L["FARM_PAUSED_DEAD"] = "Sei morto."
L["FARM_PAUSED_TAXI"] = "Su una rotta di volo."
L["FARM_PAUSED_INSTANCE"] = "All'interno di un'istanza."
L["FARM_PAUSED_RESTING"] = "In una città o locanda."
L["FARM_PAUSED_NO_ABILITIES"] = "Nessuna Abilità della Modalità Raccolta è spuntata."
L["FARM_PAUSED_NOT_LEARNED"] = "Non conosci nessuna delle tue Abilità della Modalità Raccolta spuntate."
L["FARM_PAUSED_CAT_FORM_NAMED"] = "Il tracciamento della classe %s si alterna solo in %s."
L["FARM_PAUSED_NO_STATES"] = "Nessuna Condizione di Movimento è spuntata."
L["FARM_PAUSED_NOT_MOUNTED"] = "Non sei in sella."
L["FARM_PAUSED_NOT_TRAVEL"] = "Non sei in una forma di viaggio."
L["FARM_PAUSED_NOT_ASPECT_NAMED"] = "Non stai usando %s."
L["FARM_PAUSED_NOT_GHOST_WOLF_NAMED"] = "Non sei in forma di %s."
L["FARM_PAUSED_NOT_MOUNTED_TRAVEL"] = "Non sei in sella né in una forma di viaggio."
L["FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED"] = "Non sei in sella né stai usando %s."
L["FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED"] = "Non sei in sella né in forma di %s."
L["FARM_PAUSED_MOUNTED_OFF"] = "La Modalità Raccolta non è impostata per funzionare in sella."
L["FARM_PAUSED_TRAVEL_OFF"] = "La Modalità Raccolta non è impostata per le forme di viaggio."
L["FARM_PAUSED_ASPECT_OFF_NAMED"] = "La Modalità Raccolta non è impostata per %s."
L["FARM_PAUSED_GHOST_WOLF_OFF_NAMED"] = "La Modalità Raccolta non è impostata per la forma di %s."
L["FARM_PAUSED_COMBAT"] = "In combattimento."
L["FARM_PAUSED_CASTING"] = "Stai lanciando un incantesimo."
L["FARM_PAUSED_STEALTHED"] = "In furtività."
L["FARM_PAUSED_LOOTING"] = "La finestra del bottino è aperta."
L["FARM_PAUSED_CURSOR"] = "Hai qualcosa sul cursore."
L["FARM_PAUSED_OPTIONS"] = "L'Interfaccia Opzioni è aperta."
L["FARM_PAUSED_WINDOW"] = "Una finestra è aperta."
L["FARM_PAUSED_TOOLTIP"] = "Stai leggendo una descrizione."
L["FARM_PAUSED_TARGET"] = "Stai bersagliando qualcosa che puoi attaccare."
L["FARM_PAUSED_STANDING_STILL"] = "Sei fermo."

L["CLEAR_TRACKING"] = "Cancella Tracciamento"

L["MENU_ON"] = "Attivo"
L["MENU_OFF"] = "Disattivo"
L["MENU_PERSISTENT_DESCRIPTION"] = "Ripristina il tuo tracciamento dopo che muori, cambi forma o cambi zona."
L["MENU_FARM_DESCRIPTION"] = "Alterna le tue abilità di tracciamento mentre viaggi."
L["MENU_FARM_PAUSED_REASON"] = "Motivo della pausa: %s"
L["MENU_TARGET_DESCRIPTION"] = "Traccia la specie di qualsiasi creatura che bersagli."
L["MENU_TARGET_NOTE"] = "Potrebbe non funzionare in tutte le istanze."
L["MENU_TOGGLE"] = "Attiva/Disattiva"
L["MENU_CLICK_RIGHT"] = "Clic Destro"
L["MENU_MORE_FEATURES"] = "Altre Funzionalità"
L["MENU_MORE"] = "Altri %d"
L["MENU_FEATURE_COUNT_ON"] = "%d attive"
L["MENU_FEATURE_COUNT_OFF"] = "%d disattivate"

L["MENU_OPTIONS"] = "Opzioni di Tracking Eye"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_CYCLE_FARM_ABILITY"] = "Cicla Abilità della Modalità Raccolta"
L["BINDING_TOGGLE_FARM_MODE"] = "Attiva/Disattiva Modalità Raccolta"
L["BINDING_TOGGLE_TARGET_TRACKING"] = "Attiva/Disattiva Tracciamento Automatico del Bersaglio"
L["BINDING_NOTHING_TO_CYCLE"] =
	"Nessuna Abilità della Modalità Raccolta è spuntata. Spuntane alcune in Opzioni > Add-on > Tracking Eye > Modalità Raccolta > Abilità."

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
	"Menu di tracciamento sulla minimappa e commutatore automatico per la raccolta di erbe e minerali. Alterna Trova Erbe e Trova Minerali durante la raccolta, riapplica il tracciamento dopo la morte e traccia le creature bersagliate durante le missioni. Supporta ogni abilità di tracciamento. Non perderti più nessun nodo."
L["OPTIONS_ENABLE_WELCOME"] = "Abilita Messaggio di Benvenuto"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] = "Mostra in chat un saluto di una riga al caricamento di Tracking Eye."
L["OPTIONS_ENABLE_MINIMAP"] = "Abilita Pulsante Minimappa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Tutto continua a funzionare anche con il pulsante nascosto."
L["OPTIONS_MINIMAP_NO_TRACKING"] =
	"Questo personaggio non conosce ancora alcuna abilità di tracciamento, quindi il pulsante della minimappa resta nascosto. Comparirà non appena ne imparerai una."
L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"] =
	"%s è attiva, quindi la sua icona prende il posto del pulsante. Il suo interruttore è nella pagina %s."
L["OPTIONS_HOOK_BLIZZARD"] = "Usa il Pulsante di Tracciamento Predefinito"
L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"] =
	"Anche il pulsante di tracciamento predefinito apre il menu di Tracking Eye. Lascia l'opzione disattivata se un altro add-on usa già quel pulsante."
L["OPTIONS_FEATURES_HEADER"] = "Funzionalità"

-- Key Bindings

L["OPTIONS_KEYBINDS"] = "Assegnazione Tasti"
L["OPTIONS_KEY_SET"] = "Imposta Tasto"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Apre l'elenco delle assegnazioni dei tasti del gioco, dove Tracking Eye ha una sezione tutta sua."
L["OPTIONS_KEYBINDS_DESCRIPTION"] =
	"Passa alla prossima abilità di tracciamento con un solo tasto, anche con la Modalità Raccolta disattivata."
L["OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION"] =
	"Attiva o disattiva la Modalità Raccolta senza aprire il menu della minimappa."
L["OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION"] =
	"Attiva o disattiva il Tracciamento Automatico del Bersaglio senza aprire il menu della minimappa."

-- Slash Commands

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/te"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Apre l'Interfaccia Opzioni di questo add-on."

-- Persistent Tracking

L["OPTIONS_PERSISTENT_DESCRIPTION"] =
	"Non perdere mai più il tuo tracciamento. Torna subito dopo che muori, cambi forma o cambi zona."
L["OPTIONS_ENABLE_PERSISTENT"] = "Abilita Tracciamento Persistente"
L["OPTIONS_ENABLE_PERSISTENT_DESCRIPTION"] =
	"Aspetta che tu sia fuori dal combattimento, così non ti costa mai un tempo di recupero globale in piena lotta."
L["OPTIONS_FISHING_POLE_FISH_NAMED"] = "%s Quando Equipaggi %s"
L["OPTIONS_FISHING_POLE_FISH_DESCRIPTION"] = "La tua scelta torna quando togli la canna."
L["OPTIONS_CAT_FORM_HUMANOIDS_NAMED"] = "%s: %s Quando Passi in %s"
L["OPTIONS_CAT_FORM_HUMANOIDS_STEALTH_DESCRIPTION"] =
	"Aspetta che tu lasci la furtività, e la tua scelta torna quando esci dalla forma."
L["OPTIONS_BATTLEGROUND_HUMANOIDS_NAMED"] = "%s: %s nei Campi di Battaglia"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_DESCRIPTION"] = "Valgono anche le arene, e la tua scelta torna quando esci."

-- Automatic Target Tracking

L["OPTIONS_TARGET_TRACKING_DESCRIPTION"] =
	"Bersaglia una creatura e tutte quelle della sua specie si illuminano sulla minimappa. Ottimo per le missioni!"
L["OPTIONS_ENABLE_TARGET_TRACKING"] = "Abilita Tracciamento Automatico del Bersaglio"
L["OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION"] =
	"Non cambia mai in combattimento, così i nemici che si aggiungono non ti rubano il tracciamento. Nemmeno saccheggiare un cadavere lo cambia."

-- Free Placement Mode

L["PLACEMENT_MODE"] = "Posizionamento Libero"
L["OPTIONS_PLACEMENT_DESCRIPTION"] =
	"Minimappa affollata? Stacca l'icona di tracciamento e piazzala dove vuoi sullo schermo."
L["OPTIONS_ENABLE_FREE"] = "Abilita Posizionamento Libero"
L["OPTIONS_ENABLE_FREE_DESCRIPTION"] =
	"La sua posizione è condivisa da tutti i tuoi personaggi e resta dopo i ricaricamenti e i cambi di scala dell'interfaccia."
L["OPTIONS_ICON_SHAPE"] = "Forma Icona"
L["OPTIONS_ICON_SHAPE_DESCRIPTION"] =
	"Cerchio si abbina alla minimappa; Quadrato sta bene accanto ai pulsanti delle azioni."
L["OPTIONS_SHAPE_CIRCLE"] = "Cerchio"
L["OPTIONS_SHAPE_SQUARE"] = "Quadrato"
L["OPTIONS_ICON_SCALE"] = "Dimensione Icona"
L["OPTIONS_ICON_SCALE_DESCRIPTION"] = "Si ridimensiona sul posto, così l'icona mantiene la sua posizione."
L["OPTIONS_ICON_POSITION"] = "Posizione dell'Icona"
L["OPTIONS_RESET"] = "Ripristina"
L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"] = "Riporta l'icona al centro dello schermo."

-- Farm Mode

L["TAB_FARM_MODE"] = "Modalità Raccolta"
L["OPTIONS_FARM_MODE_DESCRIPTION"] =
	"Erbe e minerali sulla stessa minimappa. La Modalità Raccolta alterna le tue abilità di tracciamento mentre viaggi, così nessun nodo ti sfugge."
L["OPTIONS_ENABLE_FARM"] = "Abilita Modalità Raccolta"
L["OPTIONS_ENABLE_FARM_DESCRIPTION"] =
	"Si mette in pausa da sola in combattimento, in città e nelle istanze, a meno che tu non lo consenta in Condizioni di Sicurezza. Lo Stato della Modalità Raccolta, nel menu della minimappa, ti dice perché."
L["OPTIONS_SILENCE_TRACKING_SOUNDS"] = "Silenzia i Suoni del Lancio delle Abilità di Tracciamento"
L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"] =
	"Solo i cambi della Modalità Raccolta diventano silenziosi. Il tracciamento che scegli tu mantiene il suo suono."
L["OPTIONS_ZOOM_MINIMAP_OUT"] = "Riduci lo Zoom della Minimappa"
L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"] =
	"Con lo zoom al minimo, la minimappa mostra i nodi tracciati da molto più lontano."
L["OPTIONS_FARM_ALLOW_WINDOWS"] = "Con una Finestra Aperta"
L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"] =
	"Attiva per continuare ad alternare con la mappa del mondo o un'altra finestra aperta, ad esempio su un secondo monitor."
L["OPTIONS_FARM_ALLOW_RESTING"] = "In Città e Locande"
L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"] =
	"In città e nelle locande non c'è niente da raccogliere. Attiva per continuare ad alternare comunque."
L["OPTIONS_FARM_ALLOW_DUNGEONS"] = "In Spedizioni e Incursioni"
L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"] =
	"Attiva per continuare ad alternare in spedizioni e incursioni, ad esempio per estrarre minerali nelle Profondità di Roccia Nera. Anche il Tram Sotterraneo conta."
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"] = "In Campi di Battaglia e Arene"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"] =
	"Attiva per continuare ad alternare nei campi di battaglia, ad esempio per erbe e minerali nella Valle d'Alterac."
L["OPTIONS_FARM_ALLOW_COMBAT"] = "In Combattimento"
L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"] =
	"Ogni cambio costa un tempo di recupero globale. Attiva per continuare ad alternare durante il combattimento."
L["OPTIONS_FARM_ALLOW_STEALTH"] = "In Furtività"
L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"] =
	"La furtività serve a restare inosservati. Attiva per continuare ad alternare comunque."
L["OPTIONS_FARM_ALLOW_STANDING_STILL"] = "Da Fermo"
L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"] =
	"Da fermo mangi, bevi, raccogli o leggi. Attiva per continuare ad alternare comunque; se sei seduto, un incantesimo ti fa alzare."
L["OPTIONS_FARM_ALLOW_TARGET"] = "Con un Nemico Bersagliato"
L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"] =
	"Ferma il ciclo mentre valuti uno scontro. Attiva per continuare ad alternare con un nemico bersagliato."
L["OPTIONS_FARM_ALLOW_TOOLTIP"] = "Mentre Leggi una Descrizione"
L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"] =
	"Ferma il ciclo mentre passi il cursore sopra qualcosa, così nessun incantesimo parte mentre leggi. Attiva per continuare ad alternare."
L["OPTIONS_FARM_MOVEMENT_CONDITIONS"] = "Condizioni di Movimento"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"] =
	"Raccogli a modo tuo, che sia in sella, a piedi o nella forma di viaggio della tua classe. La Modalità Raccolta alterna in ogni stato che spunti."
L["OPTIONS_FARM_SAFETY_CONDITIONS"] = "Condizioni di Sicurezza"
L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"] =
	"La Modalità Raccolta si mette in pausa da sola in ciascuno di questi casi. Attivane uno per continuare ad alternare lì."
L["OPTIONS_FARM_MOUNTED"] = "In Sella"
L["OPTIONS_FARM_MOUNTED_DESCRIPTION"] = "Smonta vicino a un nodo e il ciclo aspetta mentre raccogli."
L["OPTIONS_FARM_NOT_MOUNTED"] = "Non in Sella"
L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"] = "Fermati a raccogliere o a mangiare e il ciclo aspetta finché non riparti."
L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"] = "%s: Forme di Viaggio"
L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"] = "Vale anche %s."
L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"] = "Valgono anche %s e %s."
L["OPTIONS_FARM_CLASS_STATE"] = "%s: %s"
L["OPTIONS_FARM_CHEETAH_DESCRIPTION"] = "Alterna solo mentre ti muovi, come ogni altra condizione."
L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"] =
	"Utile nei giri di raccolta in gruppo, dove tutto il gruppo tiene il tuo passo."
L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"] = "Ottimo per i giri di raccolta prima della tua prima cavalcatura."
L["OPTIONS_CYCLE_SPEED"] = "Velocità del Ciclo"
L["OPTIONS_CYCLE_SPEED_DESCRIPTION"] =
	"Ogni cambio costa un tempo di recupero globale, quindi un ciclo più lento interferisce meno con i tuoi incantesimi."
L["OPTIONS_FARM_ABILITIES"] = "Abilità della Modalità Raccolta"
L["TAB_FARM_ABILITIES"] = "Abilità"
L["OPTIONS_FARM_ABILITIES_DESCRIPTION"] =
	"Spunta ciò che vuoi trovare. La Modalità Raccolta alterna ogni abilità spuntata che questo personaggio conosce e salta le altre."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"%s è disattivata, quindi queste impostazioni non vengono usate. Il suo interruttore è nella pagina %s."
L["OPTIONS_FARM_GROUP_GENERAL"] = "Professioni e Abilità Razziali"
L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"] = "Si alterna solo in %s, che conta come Non in Sella."
L["OPTIONS_FARM_PERSISTENT"] = "Includi Abilità di Tracciamento Persistente"
L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"] =
	"Non compare mai due volte, anche se è spuntata anche qui sotto. Il Tracciamento Automatico del Bersaglio la sostituisce con la specie del tuo bersaglio."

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

L["MATCH_HERB"] = "Erbalismo"
L["MATCH_MINE"] = "Estrazione"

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

L["MSG_FORMAT_LOCKED"] = "Ehi Ladri! %s (%s, %s) in %s."
L["MSG_FORMAT_HERB"] = "Ehi Erbalisti! %s (%s, %s) in %s."
L["MSG_FORMAT_MINE"] = "Ehi Minatori! %s (%s, %s) in %s."

L["CHAT_TOO_LONG"] =
	"Questo avviso è troppo lungo per la chat, quindi il gioco non lo invierà. Accorcialo prima di premere Invio."

-- Options

L["TAB_COME_AND_GET_IT"] = "Come & Get It"
L["OPTIONS_COME_AND_GET_IT_DESCRIPTION"] =
	"Hai trovato un'erba che non puoi raccogliere, una vena di minerale che non puoi estrarre o un forziere del tesoro chiuso a chiave senza un Ladro in vista? Cliccaci sopra col tasto destro e Come & Get It crea un messaggio che puoi usare per condividere o diffondere le coordinate. Essere un eroe non è mai stato così facile."
L["OPTIONS_ENABLE_COME_AND_GET_IT"] = "Abilita Come & Get It"
L["OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION"] =
	"Resta in silenzio in combattimento e nelle istanze, così la chat non ti ruba mai la tastiera in piena lotta."
L["OPTIONS_OUTPUT_NAME"] = "Uscita Predefinita"
L["OPTIONS_OUTPUT_DESCRIPTION"] =
	"Gilda raggiunge tutti i membri della gilda online, qualunque sia il loro layer o la loro zona."
L["OPTIONS_OUTPUT_NOTE"] = "%s raggiunge solo i giocatori sul tuo layer."
L["OPTIONS_OUTPUT_CHANNEL1"] = "Locale (/1)"
L["SAMPLE_EXAMPLE"] = "Esempio"
L["LOADING_ITEM"] = "Caricamento ID: %d"

--------------------------------------------------------------------------------
-- Feedback & Support
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Aiuta Tracking Eye a Salire di Livello"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Questo add-on è stato creato da giocatori che amano questo gioco e vogliono renderlo il più divertente possibile per tutti. Non chiederemo mai donazioni. La vera soddisfazione è sapere che il nostro lavoro rende il gioco un po' migliore per te. Se è così, ci farebbe piacere saperlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Ecco alcuni modi in cui puoi aiutarci a raggiungere più giocatori."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Condividi il tuo Feedback: Hai trovato un bug o hai un'idea? Faccelo sapere su Discord. Il tuo feedback ci aiuta a migliorare l'add-on, e le pull request sono sempre benvenute."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlane a un Amico: Conosci qualcuno a cui potrebbe piacere questo add-on? Parlagliene. Il passaparola aiuta più giocatori a scoprire ottimi add-on."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Aggiungilo ai Preferiti su CurseForge: Apri il link di CurseForge qui sotto, accedi e clicca sulla stella sotto il pulsante Download. I preferiti aiutano più giocatori a scoprire l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dagli una Star su GitHub: Apri il link di GitHub qui sotto, accedi e clicca su Star in alto a destra. Le Star aiutano il progetto a ottenere più strumenti gratuiti per sviluppatori."
L["OPTIONS_LEVEL_UP_THANKS"] = "Grazie per aver scelto Tracking Eye!"

L["OPTIONS_FEEDBACK"] = "Feedback e Supporto"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Link di Feedback e Supporto"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Per copiare un link, clicca nella sua casella, poi premi Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versione %s"
