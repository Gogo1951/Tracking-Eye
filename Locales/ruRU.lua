local L = LibStub("AceLocale-3.0"):NewLocale("TrackingEye", "ruRU")
if not L then
	return
end

L["ADDON_TITLE"] = "Tracking Eye" -- Full Name
L["ADDON_SHORT_NAME"] = "Tracking Eye" -- Short Name

--------------------------------------------------------------------------------
-- Printed Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"Версия %s. Настройки (включая возможность отключить это сообщение) находятся в разделе Параметры > Модификации > Tracking Eye. Нравится этот аддон? Расскажите о нём другу, добавьте его в избранное на CurseForge или поставьте Star на GitHub. (="
L["CHAT_OPTIONS_IN_COMBAT"] =
	"В целях безопасности интерфейс настроек нельзя открыть в бою."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"В целях безопасности список назначения клавиш нельзя открыть в бою."
L["KEY_BINDINGS_LOCATION"] =
	"Откройте игровое меню, затем пункт %s, затем пункт %s и найдите раздел Tracking Eye."

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Handover-Kit's popups. {old} is Come & Get It, {new} is Tracking Eye and
    {keys} is Ctrl+C or Cmd+C; keep each {word} as written, in any order.
]]

L["HANDOVER_TAKEN_OVER"] =
	"{old} теперь входит в {new}. Все ваши настройки перенесены, а {old} отключён."
L["HANDOVER_DISABLED_AGAIN"] =
	"{old} теперь входит в {new}, поэтому он снова отключён."
L["HANDOVER_RELOAD"] = "Перезагрузить интерфейс сейчас, чтобы завершить?"
L["HANDOVER_RELOAD_NOW"] = "Перезагрузить сейчас"
L["HANDOVER_LATER"] = "Позже"
L["HANDOVER_INSTALL"] =
	"{old} теперь входит в {new}. Установите {new}, чтобы и дальше получать обновления."
L["HANDOVER_COPY_HINT"] = "Нажмите {keys}, чтобы скопировать ссылку."
L["HANDOVER_OKAY"] = "Хорошо"

--------------------------------------------------------------------------------
-- Feature Names
--------------------------------------------------------------------------------

L["PERSISTENT_TRACKING"] = "Постоянное отслеживание"
L["TARGET_TRACKING"] = "Автоматическое отслеживание цели"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["FARM_STATUS"] = "Состояние Режима фарма"
L["FARM_STATUS_ACTIVE"] = "Активен"
L["FARM_STATUS_PAUSED"] = "Приостановлен"
L["MENU_TRACKING_NOW"] = "Сейчас отслеживается"
L["MENU_TRACKING_NONE"] = "Ничего"
L["MENU_CYCLE_EVERY"] = "Каждые %s сек."

L["FARM_PAUSED_DEAD"] = "Вы мертвы."
L["FARM_PAUSED_TAXI"] = "На маршруте полета."
L["FARM_PAUSED_INSTANCE"] = "Внутри подземелья."
L["FARM_PAUSED_RESTING"] = "В городе или таверне."
L["FARM_PAUSED_NO_ABILITIES"] = "Не отмечено ни одной способности Режима фарма."
L["FARM_PAUSED_NOT_LEARNED"] =
	"Вы не знаете ни одной из отмеченных способностей Режима фарма."
L["FARM_PAUSED_CAT_FORM_NAMED"] =
	"Отслеживание класса %s переключается, только когда активен %s."
L["FARM_PAUSED_NO_STATES"] = "Не отмечено ни одного из Условий передвижения."
L["FARM_PAUSED_NOT_MOUNTED"] = "Вы не верхом."
L["FARM_PAUSED_NOT_TRAVEL"] = "Вы не в походном облике."
L["FARM_PAUSED_NOT_ASPECT_NAMED"] = "%s не используется."
L["FARM_PAUSED_NOT_GHOST_WOLF_NAMED"] = "%s не активен."
L["FARM_PAUSED_NOT_MOUNTED_TRAVEL"] = "Вы не верхом и не в походном облике."
L["FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED"] = "Вы не верхом, и %s не используется."
L["FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED"] = "Вы не верхом, и %s не активен."
L["FARM_PAUSED_MOUNTED_OFF"] = "Режим фарма не настроен на работу верхом."
L["FARM_PAUSED_TRAVEL_OFF"] =
	"Режим фарма не настроен на работу в походных обликах."
L["FARM_PAUSED_ASPECT_OFF_NAMED"] =
	"Режим фарма не настроен на работу, когда используется %s."
L["FARM_PAUSED_GHOST_WOLF_OFF_NAMED"] =
	"Режим фарма не настроен на работу, когда активен %s."
L["FARM_PAUSED_COMBAT"] = "В бою."
L["FARM_PAUSED_CASTING"] = "Идет применение заклинания."
L["FARM_PAUSED_STEALTHED"] = "В незаметности."
L["FARM_PAUSED_LOOTING"] = "Открыто окно добычи."
L["FARM_PAUSED_CURSOR"] = "На курсоре что-то есть."
L["FARM_PAUSED_OPTIONS"] = "Открыт интерфейс настроек."
L["FARM_PAUSED_WINDOW"] = "Открыто окно."
L["FARM_PAUSED_TOOLTIP"] = "Вы читаете подсказку."
L["FARM_PAUSED_TARGET"] = "У вас в цели тот, кого можно атаковать."
L["FARM_PAUSED_STANDING_STILL"] = "Вы стоите на месте."

L["CLEAR_TRACKING"] = "Очистить отслеживание"

L["MENU_ON"] = "Вкл."
L["MENU_OFF"] = "Выкл."
L["MENU_PERSISTENT_DESCRIPTION"] =
	"Возвращает отслеживание после смерти, смены облика или перехода в другую зону."
L["MENU_FARM_DESCRIPTION"] = "Переключает способности отслеживания в пути."
L["MENU_FARM_PAUSED_REASON"] = "Причина паузы: %s"
L["MENU_TARGET_DESCRIPTION"] =
	"Отслеживает существ того же вида, что и ваша цель."
L["MENU_TARGET_NOTE"] = "Может работать не во всех подземельях."
L["MENU_TOGGLE"] = "Переключить"
L["MENU_CLICK_RIGHT"] = "ПКМ"
L["MENU_MORE_FEATURES"] = "Другие функции"
L["MENU_MORE"] = "Еще: %d"
L["MENU_FEATURE_COUNT_ON"] = "Вкл.: %d"
L["MENU_FEATURE_COUNT_OFF"] = "Выкл.: %d"

L["MENU_OPTIONS"] = "Настройки Tracking Eye"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_CYCLE_FARM_ABILITY"] = "Переключить способность Режима фарма"
L["BINDING_TOGGLE_FARM_MODE"] = "Вкл./выкл. Режим фарма"
L["BINDING_TOGGLE_TARGET_TRACKING"] = "Вкл./выкл. Автоматическое отслеживание цели"
L["BINDING_NOTHING_TO_CYCLE"] =
	"Не отмечено ни одной способности Режима фарма. Отметьте нужные в разделе Параметры > Модификации > Tracking Eye > Режим фарма > Способности."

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
	"Меню отслеживания на миникарте и автоматический переключатель для сбора трав и руды. Чередует Поиск трав и Поиск минералов во время фарма, восстанавливает отслеживание после смерти, а во время заданий отслеживает существ, взятых в цель. Поддерживает все способности отслеживания. Не упустите ни одного ресурса."
L["OPTIONS_ENABLE_WELCOME"] = "Включить приветственное сообщение"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Выводит в чат однострочное приветствие при загрузке Tracking Eye."
L["OPTIONS_ENABLE_MINIMAP"] = "Включить кнопку у мини-карты"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] =
	"Все продолжает работать и со скрытой кнопкой."
L["OPTIONS_MINIMAP_NO_TRACKING"] =
	"Этот персонаж ещё не знает ни одной способности отслеживания, поэтому кнопка у мини-карты скрыта. Она появится, как только вы изучите такую способность."
L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"] =
	'%s включён, поэтому его значок заменяет кнопку. Его переключатель находится на странице "%s".'
L["OPTIONS_HOOK_BLIZZARD"] = "Использовать стандартную кнопку отслеживания"
L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"] =
	"Стандартная кнопка отслеживания тоже открывает меню Tracking Eye. Не включайте, если эту кнопку уже использует другой аддон."
L["OPTIONS_FEATURES_HEADER"] = "Функции"

-- Key Bindings

L["OPTIONS_KEYBINDS"] = "Назначение клавиш"
L["OPTIONS_KEY_SET"] = "Назначить клавишу"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Открывает игровой список назначения клавиш, где у Tracking Eye есть собственный раздел."
L["OPTIONS_KEYBINDS_DESCRIPTION"] =
	"Переходит к следующей способности отслеживания одной клавишей, даже при выключенном Режиме фарма."
L["OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION"] =
	"Включает или выключает Режим фарма, не открывая меню у мини-карты."
L["OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION"] =
	"Включает или выключает Автоматическое отслеживание цели, не открывая меню у мини-карты."

-- Slash Commands

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/te"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Открывает интерфейс настроек этого аддона."

-- Persistent Tracking

L["OPTIONS_PERSISTENT_DESCRIPTION"] =
	"Больше никогда не теряйте отслеживание. Оно сразу возвращается после смерти, смены облика или перехода в другую зону."
L["OPTIONS_ENABLE_PERSISTENT"] = "Включить Постоянное отслеживание"
L["OPTIONS_ENABLE_PERSISTENT_DESCRIPTION"] =
	"Ждет, пока вы выйдете из боя, поэтому никогда не тратит глобальное время восстановления посреди схватки."
L["OPTIONS_FISHING_POLE_FISH_NAMED"] = "%s при экипировке: %s"
L["OPTIONS_FISHING_POLE_FISH_DESCRIPTION"] =
	"Ваш собственный выбор вернется, когда вы уберете удочку."
L["OPTIONS_CAT_FORM_HUMANOIDS_NAMED"] = "%s: %s при переходе в %s"
L["OPTIONS_CAT_FORM_HUMANOIDS_STEALTH_DESCRIPTION"] =
	"Дожидается выхода из незаметности, а ваш выбор вернется, когда вы покинете облик."
L["OPTIONS_BATTLEGROUND_HUMANOIDS_NAMED"] = "%s: %s на полях боя"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_DESCRIPTION"] =
	"Арены тоже считаются, а ваш выбор вернется, когда вы их покинете."

-- Automatic Target Tracking

L["OPTIONS_TARGET_TRACKING_DESCRIPTION"] =
	"Возьмите существо в цель, и все его сородичи появятся на мини-карте. Отлично подходит для заданий!"
L["OPTIONS_ENABLE_TARGET_TRACKING"] = "Включить Автоматическое отслеживание цели"
L["OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION"] =
	"Не переключается в бою, поэтому набежавшие противники не собьют отслеживание. Обыск трупа тоже его не переключит."

-- Free Placement Mode

L["PLACEMENT_MODE"] = "Свободное перемещение"
L["OPTIONS_PLACEMENT_DESCRIPTION"] =
	"Мини-карта перегружена? Снимите с нее значок отслеживания и поставьте в любое место экрана."
L["OPTIONS_ENABLE_FREE"] = "Включить Свободное перемещение"
L["OPTIONS_ENABLE_FREE_DESCRIPTION"] =
	"Его место общее для всех ваших персонажей и сохраняется после перезагрузки интерфейса и смены его масштаба."
L["OPTIONS_ICON_SHAPE"] = "Форма значка"
L["OPTIONS_ICON_SHAPE_DESCRIPTION"] =
	"Круг сочетается с мини-картой, Квадрат аккуратно встает рядом с кнопками панели команд."
L["OPTIONS_SHAPE_CIRCLE"] = "Круг"
L["OPTIONS_SHAPE_SQUARE"] = "Квадрат"
L["OPTIONS_ICON_SCALE"] = "Размер значка"
L["OPTIONS_ICON_SCALE_DESCRIPTION"] =
	"Меняет размер на месте, так что значок не сдвигается."
L["OPTIONS_ICON_POSITION"] = "Положение значка"
L["OPTIONS_RESET"] = "Сбросить"
L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"] = "Возвращает значок в центр экрана."

-- Farm Mode

L["TAB_FARM_MODE"] = "Режим фарма"
L["OPTIONS_FARM_MODE_DESCRIPTION"] =
	"Травы и руда на одной мини-карте. Режим фарма переключает способности отслеживания в пути, чтобы ни один ресурс не ускользнул от вас."
L["OPTIONS_ENABLE_FARM"] = "Включить Режим фарма"
L["OPTIONS_ENABLE_FARM_DESCRIPTION"] =
	"Сам встает на паузу в бою, в городах и подземельях, если вы не разрешите это в разделе Условия безопасности. Причину показывает Состояние Режима фарма в меню у мини-карты."
L["OPTIONS_SILENCE_TRACKING_SOUNDS"] =
	"Заглушить звуки применения способностей отслеживания"
L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"] =
	"Затихают только переключения самого Режима фарма. Отслеживание, выбранное вами, по-прежнему звучит."
L["OPTIONS_ZOOM_MINIMAP_OUT"] = "Отдалить мини-карту"
L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"] =
	"При максимальном отдалении мини-карта показывает отслеживаемые ресурсы с гораздо большего расстояния."
L["OPTIONS_FARM_ALLOW_WINDOWS"] = "При открытом окне"
L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"] =
	"Включите, чтобы чередование продолжалось при открытой карте мира или другом окне, например на втором мониторе."
L["OPTIONS_FARM_ALLOW_RESTING"] = "В городах и тавернах"
L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"] =
	"В городах и тавернах нечего собирать. Включите, чтобы чередование все равно продолжалось."
L["OPTIONS_FARM_ALLOW_DUNGEONS"] = "В подземельях и рейдах"
L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"] =
	"Включите, чтобы чередование продолжалось в подземельях и рейдах, например при добыче руды в Глубинах Черной горы. Подземный поезд тоже считается."
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"] = "На полях боя и аренах"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"] =
	"Включите, чтобы чередование продолжалось на полях боя, например ради трав и руды в Альтеракской долине."
L["OPTIONS_FARM_ALLOW_COMBAT"] = "В бою"
L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"] =
	"Каждое переключение тратит глобальное время восстановления. Включите, чтобы чередование продолжалось и в бою."
L["OPTIONS_FARM_ALLOW_STEALTH"] = "В незаметности"
L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"] =
	"Незаметность нужна, чтобы оставаться незамеченным. Включите, чтобы чередование все равно продолжалось."
L["OPTIONS_FARM_ALLOW_STANDING_STILL"] = "Когда стоите на месте"
L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"] =
	"На месте вы обычно едите, пьете, собираете или читаете. Включите, чтобы чередование все равно продолжалось; если вы сидите, заклинание поднимет вас."
L["OPTIONS_FARM_ALLOW_TARGET"] = "Когда в цели враг"
L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"] =
	"Придерживает цикл, пока вы оцениваете бой. Включите, чтобы чередование продолжалось с врагом в цели."
L["OPTIONS_FARM_ALLOW_TOOLTIP"] = "Когда читаете подсказку"
L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"] =
	"Придерживает цикл, пока вы наводите курсор на что-то, чтобы заклинание не сработало посреди чтения. Включите, чтобы чередование продолжалось."
L["OPTIONS_FARM_MOVEMENT_CONDITIONS"] = "Условия передвижения"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"] =
	"Фармите как удобно, будь то верхом, пешком или в походном облике вашего класса. Режим фарма работает в любом отмеченном состоянии."
L["OPTIONS_FARM_SAFETY_CONDITIONS"] = "Условия безопасности"
L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"] =
	"Режим фарма сам приостанавливается в каждом из этих случаев. Включите пункт, чтобы продолжать смену там."
L["OPTIONS_FARM_MOUNTED"] = "Верхом"
L["OPTIONS_FARM_MOUNTED_DESCRIPTION"] =
	"Спешьтесь у ресурса, и цикл подождет, пока вы собираете."
L["OPTIONS_FARM_NOT_MOUNTED"] = "Пешком"
L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"] =
	"Остановитесь, чтобы собрать ресурс или поесть, и цикл подождет, пока вы не двинетесь дальше."
L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"] = "%s: походные облики"
L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"] = "%s тоже считается."
L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"] = "%s и %s тоже считаются."
L["OPTIONS_FARM_CLASS_STATE"] = "%s: %s"
L["OPTIONS_FARM_CHEETAH_DESCRIPTION"] =
	"Переключает только в движении, как и при любом другом условии."
L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"] =
	"Удобно при групповом сборе, когда вся группа держит ваш темп."
L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"] =
	"Отлично подходит для сбора ресурсов до первого средства передвижения."
L["OPTIONS_CYCLE_SPEED"] = "Скорость цикла"
L["OPTIONS_CYCLE_SPEED_DESCRIPTION"] =
	"Каждое переключение тратит глобальное время восстановления, поэтому медленный цикл меньше мешает вашим заклинаниям."
L["OPTIONS_FARM_ABILITIES"] = "Способности Режима фарма"
L["TAB_FARM_ABILITIES"] = "Способности"
L["OPTIONS_FARM_ABILITIES_DESCRIPTION"] =
	"Отметьте то, что хотите найти. Режим фарма переключает все отмеченные способности, известные этому персонажу, и пропускает остальные."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	'%s выключен, поэтому эти настройки не используются. Его переключатель находится на странице "%s".'
L["OPTIONS_FARM_GROUP_GENERAL"] = "Профессии и расовые способности"
L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"] =
	"Переключается, только когда активен %s, а это относится к условию Пешком."
L["OPTIONS_FARM_PERSISTENT"] = "Включать способность постоянного отслеживания"
L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"] =
	"Никогда не появляется дважды, даже если отмечена и ниже. Автоматическое отслеживание цели подставляет вместо нее вид вашей цели."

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

L["MATCH_HERB"] = "Травничество"
L["MATCH_MINE"] = "Горное дело"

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

L["MSG_FORMAT_LOCKED"] = "Эй, разбойники! %s (%s, %s), %s."
L["MSG_FORMAT_HERB"] = "Эй, травники! %s (%s, %s), %s."
L["MSG_FORMAT_MINE"] = "Эй, рудокопы! %s (%s, %s), %s."

L["CHAT_TOO_LONG"] =
	"Это сообщение слишком длинное для чата, поэтому игра его не отправит. Сократите его, прежде чем нажать Enter."

-- Options

L["TAB_COME_AND_GET_IT"] = "Come & Get It"
L["OPTIONS_COME_AND_GET_IT_DESCRIPTION"] =
	"Нашли траву, которую не можете собрать, рудную жилу, которую не можете разработать, или запертый сундук с сокровищами, а разбойника рядом нет? Щелкните по находке правой кнопкой мыши, и Come & Get It создаст сообщение, с помощью которого можно поделиться координатами или объявить их всем. Быть героем еще никогда не было так просто."
L["OPTIONS_ENABLE_COME_AND_GET_IT"] = "Включить Come & Get It"
L["OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION"] =
	"Молчит в бою и в подземельях, чтобы окно чата не перехватывало клавиатуру посреди схватки."
L["OPTIONS_OUTPUT_NAME"] = "Вывод по умолчанию"
L["OPTIONS_OUTPUT_DESCRIPTION"] =
	"Гильдия доходит до всех согильдийцев в сети, на любом слое и в любой зоне."
L["OPTIONS_OUTPUT_NOTE"] = "%s доходит только до игроков на вашем слое."
L["OPTIONS_OUTPUT_CHANNEL1"] = "Локальный (/1)"
L["SAMPLE_EXAMPLE"] = "Пример"
L["LOADING_ITEM"] = "Загрузка ID: %d"

--------------------------------------------------------------------------------
-- Feedback & Support
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Помогите Tracking Eye повысить уровень"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Этот аддон создали игроки, которые любят эту игру и хотят сделать её как можно интереснее для всех. Мы никогда не будем просить пожертвований. Настоящая награда для нас в том, чтобы знать, что наша работа делает игру хоть немного лучше для вас. Если это так, мы будем рады об этом услышать!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"Вот несколько способов помочь нам привлечь больше игроков."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Поделитесь отзывом: нашли ошибку или есть идея? Расскажите нам в Discord. Ваши отзывы помогают нам улучшать аддон, а пул-реквесты всегда приветствуются."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Расскажите другу: знаете кого-то, кому может понравиться этот аддон? Расскажите ему о нём. Сарафанное радио помогает большему числу игроков находить отличные аддоны."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Добавьте в избранное на CurseForge: откройте ссылку на CurseForge ниже, войдите в аккаунт и нажмите на звёздочку под кнопкой Download. Избранное помогает большему числу игроков находить аддон."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Поставьте Star на GitHub: откройте ссылку на GitHub ниже, войдите в аккаунт и нажмите Star в правом верхнем углу. Звёзды помогают проекту получать больше бесплатных инструментов для разработчиков."
L["OPTIONS_LEVEL_UP_THANKS"] = "Спасибо, что выбрали Tracking Eye!"

L["OPTIONS_FEEDBACK"] = "Отзывы и поддержка"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Ссылки для отзывов и поддержки"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] =
	"Чтобы скопировать ссылку, щёлкните по её полю, затем нажмите Ctrl+A и Ctrl+C."
L["OPTIONS_VERSION"] = "Версия %s"
