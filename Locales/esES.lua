local L = LibStub("AceLocale-3.0"):NewLocale("TrackingEye", "esES")
if not L then
	return
end

L["ADDON_TITLE"] = "Tracking Eye" -- Full Name
L["ADDON_SHORT_NAME"] = "Tracking Eye" -- Short Name

--------------------------------------------------------------------------------
-- Printed Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Versión %s. Los ajustes (incluida la opción de desactivar este mensaje) están en Opciones > Addons > Tracking Eye. ¿Te gusta este complemento? Cuéntaselo a un amigo, márcalo como favorito en CurseForge o dale una Star en GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "Como medida de seguridad, la Interfaz de Opciones no se puede abrir durante el combate."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Como medida de seguridad, la lista de atajos de teclado no se puede abrir durante el combate."
L["KEY_BINDINGS_LOCATION"] =
	"Abre el menú del juego, ve a %s y luego a %s. Allí encontrarás la sección de Tracking Eye."

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Handover-Kit's popups. {old} is Come & Get It, {new} is Tracking Eye and
    {keys} is Ctrl+C or Cmd+C; keep each {word} as written, in any order.
]]

L["HANDOVER_TAKEN_OVER"] =
	"{old} ahora forma parte de {new}. Todos tus ajustes se han migrado y {old} se ha desactivado."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ahora forma parte de {new}, así que se ha vuelto a desactivar."
L["HANDOVER_RELOAD"] = "¿Recargar ahora para terminar?"
L["HANDOVER_RELOAD_NOW"] = "Recargar ahora"
L["HANDOVER_LATER"] = "Más tarde"
L["HANDOVER_INSTALL"] = "{old} ahora forma parte de {new}. Instala {new} para seguir recibiendo actualizaciones."
L["HANDOVER_COPY_HINT"] = "Pulsa {keys} para copiar el enlace."
L["HANDOVER_OKAY"] = "Aceptar"

--------------------------------------------------------------------------------
-- Feature Names
--------------------------------------------------------------------------------

L["PERSISTENT_TRACKING"] = "Rastreo persistente"
L["TARGET_TRACKING"] = "Rastreo automático de objetivo"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["FARM_STATUS"] = "Estado del Modo de recolección"
L["FARM_STATUS_ACTIVE"] = "Activo"
L["FARM_STATUS_PAUSED"] = "En pausa"
L["MENU_TRACKING_NOW"] = "Rastreo actual"
L["MENU_TRACKING_NONE"] = "Nada"
L["MENU_CYCLE_EVERY"] = "Cada %s segundos"

L["FARM_PAUSED_DEAD"] = "Estás muerto."
L["FARM_PAUSED_TAXI"] = "En una ruta de vuelo."
L["FARM_PAUSED_INSTANCE"] = "Dentro de una estancia."
L["FARM_PAUSED_RESTING"] = "En una ciudad o posada."
L["FARM_PAUSED_NO_ABILITIES"] = "No hay Habilidades del Modo de recolección marcadas."
L["FARM_PAUSED_NOT_LEARNED"] = "No conoces ninguna de tus Habilidades del Modo de recolección marcadas."
L["FARM_PAUSED_CAT_FORM_NAMED"] = "El rastreo de %s solo alterna en %s."
L["FARM_PAUSED_NO_STATES"] = "No hay Condiciones de movimiento marcadas."
L["FARM_PAUSED_NOT_MOUNTED"] = "No estás montado."
L["FARM_PAUSED_NOT_TRAVEL"] = "No estás en una forma de viaje."
L["FARM_PAUSED_NOT_ASPECT_NAMED"] = "No estás usando %s."
L["FARM_PAUSED_NOT_GHOST_WOLF_NAMED"] = "No estás en forma de %s."
L["FARM_PAUSED_NOT_MOUNTED_TRAVEL"] = "No estás montado ni en una forma de viaje."
L["FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED"] = "No estás montado ni usando %s."
L["FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED"] = "No estás montado ni en forma de %s."
L["FARM_PAUSED_MOUNTED_OFF"] = "El Modo de recolección no está configurado para ir montado."
L["FARM_PAUSED_TRAVEL_OFF"] = "El Modo de recolección no está configurado para formas de viaje."
L["FARM_PAUSED_ASPECT_OFF_NAMED"] = "El Modo de recolección no está configurado para %s."
L["FARM_PAUSED_GHOST_WOLF_OFF_NAMED"] = "El Modo de recolección no está configurado para la forma de %s."
L["FARM_PAUSED_COMBAT"] = "En combate."
L["FARM_PAUSED_CASTING"] = "Lanzando un hechizo."
L["FARM_PAUSED_STEALTHED"] = "En sigilo."
L["FARM_PAUSED_LOOTING"] = "La ventana de botín está abierta."
L["FARM_PAUSED_CURSOR"] = "Tienes algo en el cursor."
L["FARM_PAUSED_OPTIONS"] = "La Interfaz de Opciones está abierta."
L["FARM_PAUSED_WINDOW"] = "Hay una ventana abierta."
L["FARM_PAUSED_TOOLTIP"] = "Estás leyendo una descripción."
L["FARM_PAUSED_TARGET"] = "Tienes como objetivo algo que puedes atacar."
L["FARM_PAUSED_STANDING_STILL"] = "Estás quieto."

L["CLEAR_TRACKING"] = "Borrar rastreo"

L["MENU_ON"] = "Activado"
L["MENU_OFF"] = "Desactivado"
L["MENU_PERSISTENT_DESCRIPTION"] = "Recupera tu rastreo cuando mueres, cambias de forma o cambias de zona."
L["MENU_FARM_DESCRIPTION"] = "Alterna tus habilidades de rastreo mientras viajas."
L["MENU_FARM_PAUSED_REASON"] = "Motivo de la pausa: %s"
L["MENU_TARGET_DESCRIPTION"] = "Rastrea la especie de cualquier criatura que tengas como objetivo."
L["MENU_TARGET_NOTE"] = "Puede que no funcione en todas las instancias."
L["MENU_TOGGLE"] = "Alternar"
L["MENU_CLICK_RIGHT"] = "Clic derecho"
L["MENU_MORE_FEATURES"] = "Más funciones"
L["MENU_MORE"] = "%d más"
L["MENU_FEATURE_COUNT_ON"] = "%d activadas"
L["MENU_FEATURE_COUNT_OFF"] = "%d desactivadas"

L["MENU_OPTIONS"] = "Opciones de Tracking Eye"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_CYCLE_FARM_ABILITY"] = "Alternar habilidad del Modo de recolección"
L["BINDING_TOGGLE_FARM_MODE"] = "Activar/desactivar Modo de recolección"
L["BINDING_TOGGLE_TARGET_TRACKING"] = "Activar/desactivar Rastreo automático de objetivo"
L["BINDING_NOTHING_TO_CYCLE"] =
	"No hay Habilidades del Modo de recolección marcadas. Marca algunas en Opciones > Addons > Tracking Eye > Modo de recolección > Habilidades."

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
	"Menú de rastreo en el minimapa y cambio automático para recolectar hierbas y minerales. Alterna entre Buscar hierbas y Buscar minerales mientras recolectas, vuelve a aplicar el rastreo después de morir y rastrea las criaturas que tienes como objetivo mientras haces misiones. Compatible con todas las habilidades de rastreo. No te pierdas ni un solo nodo."
L["OPTIONS_ENABLE_WELCOME"] = "Habilitar mensaje de bienvenida"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] = "Muestra un saludo de una línea en el chat al cargarse Tracking Eye."
L["OPTIONS_ENABLE_MINIMAP"] = "Habilitar botón del minimapa"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "Todo sigue funcionando con el botón oculto."
L["OPTIONS_MINIMAP_NO_TRACKING"] =
	"Este personaje aún no conoce ninguna habilidad de rastreo, así que el botón del minimapa permanece oculto. Aparecerá en cuanto aprendas una."
L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"] =
	"%s está activado, así que su icono ocupa el lugar del botón. Su interruptor está en la página %s."
L["OPTIONS_HOOK_BLIZZARD"] = "Usar el botón de rastreo predeterminado"
L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"] =
	"El botón de rastreo predeterminado también abre el menú de Tracking Eye. Déjalo desactivado si otro complemento ya usa ese botón."
L["OPTIONS_FEATURES_HEADER"] = "Funciones"

-- Key Bindings

L["OPTIONS_KEYBINDS"] = "Atajos de teclado"
L["OPTIONS_KEY_SET"] = "Asignar tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre la lista de atajos de teclado del juego, donde Tracking Eye tiene su propia sección."
L["OPTIONS_KEYBINDS_DESCRIPTION"] =
	"Salta a la siguiente habilidad de rastreo con una sola tecla, incluso con el Modo de recolección desactivado."
L["OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION"] =
	"Activa o desactiva el Modo de recolección sin abrir el menú del minimapa."
L["OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION"] =
	"Activa o desactiva el Rastreo automático de objetivo sin abrir el menú del minimapa."

-- Slash Commands

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/te"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre la Interfaz de Opciones de este complemento."

-- Persistent Tracking

L["OPTIONS_PERSISTENT_DESCRIPTION"] =
	"No vuelvas a perder tu rastreo. Regresa enseguida cuando mueres, cambias de forma o cambias de zona."
L["OPTIONS_ENABLE_PERSISTENT"] = "Habilitar Rastreo persistente"
L["OPTIONS_ENABLE_PERSISTENT_DESCRIPTION"] =
	"Espera a que salgas de combate, así nunca te cuesta un tiempo de reutilización global en plena pelea."
L["OPTIONS_FISHING_POLE_FISH_NAMED"] = "%s al equipar %s"
L["OPTIONS_FISHING_POLE_FISH_DESCRIPTION"] = "Tu propia elección vuelve cuando te quitas la caña."
L["OPTIONS_CAT_FORM_HUMANOIDS_NAMED"] = "%s: %s al cambiar a %s"
L["OPTIONS_CAT_FORM_HUMANOIDS_STEALTH_DESCRIPTION"] =
	"Espera a que salgas del sigilo, y tu propia elección vuelve cuando sales de la forma."
L["OPTIONS_BATTLEGROUND_HUMANOIDS_NAMED"] = "%s: %s en campos de batalla"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_DESCRIPTION"] =
	"Las arenas también cuentan, y tu propia elección vuelve cuando sales."

-- Automatic Target Tracking

L["OPTIONS_TARGET_TRACKING_DESCRIPTION"] =
	"Toma como objetivo una criatura y el resto de su especie se ilumina en tu minimapa. ¡Ideal para hacer misiones!"
L["OPTIONS_ENABLE_TARGET_TRACKING"] = "Habilitar Rastreo automático de objetivo"
L["OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION"] =
	"Nunca cambia en combate, así que los enemigos que se suman a la pelea no te quitan el rastreo. Saquear un cadáver tampoco lo cambia."

-- Free Placement Mode

L["PLACEMENT_MODE"] = "Modo de ubicación libre"
L["OPTIONS_PLACEMENT_DESCRIPTION"] =
	"¿Minimapa abarrotado? Saca de él el icono de rastreo y colócalo donde quieras en la pantalla."
L["OPTIONS_ENABLE_FREE"] = "Habilitar Modo de ubicación libre"
L["OPTIONS_ENABLE_FREE_DESCRIPTION"] =
	"Su posición la comparten todos tus personajes y se mantiene tras recargar la interfaz o cambiar su escala."
L["OPTIONS_ICON_SHAPE"] = "Forma del icono"
L["OPTIONS_ICON_SHAPE_DESCRIPTION"] =
	"Círculo combina con el minimapa; Cuadrado encaja bien junto a los botones de acción."
L["OPTIONS_SHAPE_CIRCLE"] = "Círculo"
L["OPTIONS_SHAPE_SQUARE"] = "Cuadrado"
L["OPTIONS_ICON_SCALE"] = "Tamaño del icono"
L["OPTIONS_ICON_SCALE_DESCRIPTION"] = "Cambia de tamaño sin moverse, así que el icono conserva su sitio."
L["OPTIONS_ICON_POSITION"] = "Posición del icono"
L["OPTIONS_RESET"] = "Restablecer"
L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"] = "Devuelve el icono al centro de tu pantalla."

-- Farm Mode

L["TAB_FARM_MODE"] = "Modo de recolección"
L["OPTIONS_FARM_MODE_DESCRIPTION"] =
	"Hierbas y minerales en el mismo minimapa. El Modo de recolección alterna tus habilidades de rastreo mientras viajas, para que no se te escape ningún nodo."
L["OPTIONS_ENABLE_FARM"] = "Habilitar Modo de recolección"
L["OPTIONS_ENABLE_FARM_DESCRIPTION"] =
	"Se pausa solo en combate, en ciudades y en estancias, salvo que lo permitas en Condiciones de seguridad. El Estado del Modo de recolección, en el menú del minimapa, te dice el motivo."
L["OPTIONS_SILENCE_TRACKING_SOUNDS"] = "Silenciar sonidos al lanzar habilidades de rastreo"
L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"] =
	"Solo se silencian los cambios del propio Modo de recolección. El rastreo que eliges tú sigue sonando."
L["OPTIONS_ZOOM_MINIMAP_OUT"] = "Alejar el minimapa"
L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"] =
	"Con el zoom al mínimo, el minimapa muestra los nodos rastreados desde mucho más lejos."
L["OPTIONS_FARM_ALLOW_WINDOWS"] = "Con una ventana abierta"
L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"] =
	"Actívalo para seguir alternando con el mapa del mundo u otra ventana abierta, por ejemplo en un segundo monitor."
L["OPTIONS_FARM_ALLOW_RESTING"] = "En ciudades y posadas"
L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"] =
	"En ciudades y posadas no hay nada que recolectar. Actívalo para seguir alternando ahí de todos modos."
L["OPTIONS_FARM_ALLOW_DUNGEONS"] = "En mazmorras y bandas"
L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"] =
	"Actívalo para seguir alternando en mazmorras y bandas, por ejemplo al minar en las Profundidades de Roca Negra. El Tranvía Subterráneo también cuenta."
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"] = "En campos de batalla y arenas"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"] =
	"Actívalo para seguir alternando en campos de batalla, por ejemplo para hierbas y menas en el Valle de Alterac."
L["OPTIONS_FARM_ALLOW_COMBAT"] = "En combate"
L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"] =
	"Cada cambio cuesta un tiempo de reutilización global. Actívalo para seguir alternando en plena pelea."
L["OPTIONS_FARM_ALLOW_STEALTH"] = "En sigilo"
L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"] =
	"El sigilo sirve para pasar desapercibido. Actívalo para seguir alternando igualmente."
L["OPTIONS_FARM_ALLOW_STANDING_STILL"] = "Al estar quieto"
L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"] =
	"Estar quieto es cuando comes, bebes, recolectas o lees. Actívalo para seguir alternando igualmente; si estás sentado, un hechizo te levanta."
L["OPTIONS_FARM_ALLOW_TARGET"] = "Con un enemigo como objetivo"
L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"] =
	"Detiene el ciclo mientras evalúas una pelea. Actívalo para seguir alternando con un enemigo como objetivo."
L["OPTIONS_FARM_ALLOW_TOOLTIP"] = "Al leer una descripción"
L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"] =
	"Detiene el ciclo mientras pasas el cursor sobre algo, para que ningún hechizo salte a mitad de lectura. Actívalo para seguir alternando."
L["OPTIONS_FARM_MOVEMENT_CONDITIONS"] = "Condiciones de movimiento"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"] =
	"Recolecta a tu manera, ya sea montado, a pie o en la forma de viaje de tu clase. El Modo de recolección alterna en cualquier estado que marques."
L["OPTIONS_FARM_SAFETY_CONDITIONS"] = "Condiciones de seguridad"
L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"] =
	"El Modo de recolección se pausa solo en cada uno de estos. Activa uno para seguir alternando allí."
L["OPTIONS_FARM_MOUNTED"] = "Montado"
L["OPTIONS_FARM_MOUNTED_DESCRIPTION"] = "Desmonta junto a un nodo y el ciclo espera mientras recolectas."
L["OPTIONS_FARM_NOT_MOUNTED"] = "No montado"
L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"] =
	"Detente a recolectar o a comer y el ciclo espera hasta que sigas tu camino."
L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"] = "%s: Formas de viaje"
L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"] = "%s también cuenta."
L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"] = "%s y %s también cuentan."
L["OPTIONS_FARM_CLASS_STATE"] = "%s: %s"
L["OPTIONS_FARM_CHEETAH_DESCRIPTION"] = "Solo alterna mientras te mueves, como cualquier otra condición."
L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"] = "Muy útil al recolectar en grupo, ya que todo el grupo sigue tu ritmo."
L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"] = "Ideal para rutas de recolección antes de tu primera montura."
L["OPTIONS_CYCLE_SPEED"] = "Velocidad del ciclo"
L["OPTIONS_CYCLE_SPEED_DESCRIPTION"] =
	"Cada cambio cuesta un tiempo de reutilización global, así que un ciclo más lento choca menos con tus propios hechizos."
L["OPTIONS_FARM_ABILITIES"] = "Habilidades del Modo de recolección"
L["TAB_FARM_ABILITIES"] = "Habilidades"
L["OPTIONS_FARM_ABILITIES_DESCRIPTION"] =
	"Marca lo que quieras encontrar. El Modo de recolección alterna cada habilidad marcada que conozca este personaje y omite el resto."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"%s está desactivado, así que estos ajustes no se están usando. Su interruptor está en la página %s."
L["OPTIONS_FARM_GROUP_GENERAL"] = "Profesiones y habilidades raciales"
L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"] = "Solo alterna en %s, que cuenta como No montado."
L["OPTIONS_FARM_PERSISTENT"] = "Incluir Habilidad de rastreo persistente"
L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"] =
	"Nunca aparece dos veces, aunque también esté marcada abajo. El Rastreo automático de objetivo la sustituye por la especie de tu objetivo."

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

L["MATCH_HERB"] = "Botánica;Herboristería"
L["MATCH_MINE"] = "Minería"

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

L["MSG_FORMAT_LOCKED"] = "¡Ey, Pícaros! %s (%s, %s) en %s."
L["MSG_FORMAT_HERB"] = "¡Ey, Herboristas! %s (%s, %s) en %s."
L["MSG_FORMAT_MINE"] = "¡Ey, Mineros! %s (%s, %s) en %s."

L["CHAT_TOO_LONG"] =
	"Este aviso es demasiado largo para el chat, así que el juego no lo enviará. Acórtalo antes de pulsar Intro."

-- Options

L["TAB_COME_AND_GET_IT"] = "Come & Get It"
L["OPTIONS_COME_AND_GET_IT_DESCRIPTION"] =
	"¿Has encontrado una hierba que no puedes recoger, una veta de mineral que no puedes extraer o un cofre del tesoro cerrado con llave sin ningún Pícaro a la vista? Haz clic derecho encima y Come & Get It crea un mensaje que puedes usar para compartir o difundir las coordenadas. Ser un héroe nunca ha sido tan fácil."
L["OPTIONS_ENABLE_COME_AND_GET_IT"] = "Habilitar Come & Get It"
L["OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION"] =
	"Se queda en silencio en combate y en estancias, así que el chat nunca te quita el teclado en plena pelea."
L["OPTIONS_OUTPUT_NAME"] = "Salida predeterminada"
L["OPTIONS_OUTPUT_DESCRIPTION"] = "Hermandad llega a todos los miembros conectados, sea cual sea su capa o su zona."
L["OPTIONS_OUTPUT_NOTE"] = "%s solo llega a los jugadores de tu capa."
L["OPTIONS_OUTPUT_CHANNEL1"] = "Local (/1)"
L["SAMPLE_EXAMPLE"] = "Ejemplo"
L["LOADING_ITEM"] = "Cargando ID: %d"

--------------------------------------------------------------------------------
-- Feedback & Support
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Ayuda a Tracking Eye a subir de nivel"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este complemento lo crearon jugadores que aman este juego y quieren hacerlo lo más divertido posible para todos. Nunca pediremos donaciones. La verdadera satisfacción está en saber que nuestro trabajo hace el juego un poco mejor para ti. Si es así, ¡nos encantaría saberlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Estas son algunas formas en las que puedes ayudarnos a llegar a más jugadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Comparte tus comentarios: ¿Has encontrado un error o tienes una idea? Cuéntanoslo en Discord. Tus comentarios nos ayudan a mejorar el complemento, y las pull requests siempre son bienvenidas."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Cuéntaselo a un amigo: ¿Conoces a alguien que podría disfrutar de este complemento? Háblale de él. El boca a boca ayuda a que más jugadores descubran grandes complementos."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Márcalo como favorito en CurseForge: Abre el enlace de CurseForge de abajo, inicia sesión y haz clic en la estrella que hay bajo el botón Download. Los favoritos ayudan a que más jugadores descubran el complemento."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dale una Star en GitHub: Abre el enlace de GitHub de abajo, inicia sesión y haz clic en Star, arriba a la derecha. Las Stars ayudan a que el proyecto pueda optar a más herramientas gratuitas para desarrolladores."
L["OPTIONS_LEVEL_UP_THANKS"] = "¡Gracias por elegir Tracking Eye!"

L["OPTIONS_FEEDBACK"] = "Comentarios y soporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Enlaces de comentarios y soporte"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar un enlace, haz clic en su casilla y pulsa Ctrl+A y Ctrl+C."
L["OPTIONS_VERSION"] = "Versión %s"
