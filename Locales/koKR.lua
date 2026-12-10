local L = LibStub("AceLocale-3.0"):NewLocale("TrackingEye", "koKR")
if not L then
	return
end

L["ADDON_TITLE"] = "Tracking Eye" -- Full Name
L["ADDON_SHORT_NAME"] = "Tracking Eye" -- Short Name

--------------------------------------------------------------------------------
-- Printed Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"버전 %s. 설정(이 메시지를 비활성화하는 옵션 포함)은 설정 > 애드온 > Tracking Eye에 있습니다. 이 애드온이 마음에 드시나요? 친구에게 알려 주시거나, CurseForge에서 즐겨찾기에 추가하거나, GitHub에서 Star를 눌러 주세요. (="
L["CHAT_OPTIONS_IN_COMBAT"] = "안전을 위해 전투 중에는 옵션 인터페이스를 열 수 없습니다."
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "안전을 위해 전투 중에는 단축키 목록을 열 수 없습니다."
L["KEY_BINDINGS_LOCATION"] =
	"게임 메뉴를 연 다음 %s, %s 순서로 이동해 Tracking Eye 항목을 찾으세요."

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Handover-Kit's popups. {old} is Come & Get It, {new} is Tracking Eye and
    {keys} is Ctrl+C or Cmd+C; keep each {word} as written, in any order.
]]

L["HANDOVER_TAKEN_OVER"] =
	"{old} 애드온은 이제 {new}에 포함되었습니다. 모든 설정을 옮겨 왔으며, {old} 애드온은 비활성화되었습니다."
L["HANDOVER_DISABLED_AGAIN"] =
	"{old} 애드온은 이제 {new}에 포함되어 있으므로 다시 비활성화되었습니다."
L["HANDOVER_RELOAD"] = "지금 다시 불러와서 마무리할까요?"
L["HANDOVER_RELOAD_NOW"] = "지금 다시 불러오기"
L["HANDOVER_LATER"] = "나중에"
L["HANDOVER_INSTALL"] =
	"{old} 애드온은 이제 {new}에 포함되었습니다. 계속 업데이트를 받으려면 {new} 애드온을 설치하세요."
L["HANDOVER_COPY_HINT"] = "{keys} 키를 눌러 링크를 복사하세요."
L["HANDOVER_OKAY"] = "확인"

--------------------------------------------------------------------------------
-- Feature Names
--------------------------------------------------------------------------------

L["PERSISTENT_TRACKING"] = "지속 추적"
L["TARGET_TRACKING"] = "자동 대상 추적"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["FARM_STATUS"] = "파밍 모드 상태"
L["FARM_STATUS_ACTIVE"] = "활성"
L["FARM_STATUS_PAUSED"] = "일시 중지"
L["MENU_TRACKING_NOW"] = "현재 추적"
L["MENU_TRACKING_NONE"] = "없음"
L["MENU_CYCLE_EVERY"] = "%s초마다"

L["FARM_PAUSED_DEAD"] = "사망 상태입니다."
L["FARM_PAUSED_TAXI"] = "비행 경로 이용 중입니다."
L["FARM_PAUSED_INSTANCE"] = "인스턴스 내부입니다."
L["FARM_PAUSED_RESTING"] = "마을 또는 여관에 있습니다."
L["FARM_PAUSED_NO_ABILITIES"] = "체크된 파밍 모드 능력이 없습니다."
L["FARM_PAUSED_NOT_LEARNED"] = "체크한 파밍 모드 능력을 하나도 배우지 않았습니다."
L["FARM_PAUSED_CAT_FORM_NAMED"] = "%s 추적은 %s 상태에서만 순환합니다."
L["FARM_PAUSED_NO_STATES"] = "체크된 이동 조건이 없습니다."
L["FARM_PAUSED_NOT_MOUNTED"] = "탈것에 타고 있지 않습니다."
L["FARM_PAUSED_NOT_TRAVEL"] = "여행 변신 상태가 아닙니다."
L["FARM_PAUSED_NOT_ASPECT_NAMED"] = "%s 사용 중이 아닙니다."
L["FARM_PAUSED_NOT_GHOST_WOLF_NAMED"] = "%s 상태가 아닙니다."
L["FARM_PAUSED_NOT_MOUNTED_TRAVEL"] = "탈것에 타고 있지 않고 여행 변신 상태도 아닙니다."
L["FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED"] = "탈것에 타고 있지 않고 %s 사용 중도 아닙니다."
L["FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED"] = "탈것에 타고 있지 않고 %s 상태도 아닙니다."
L["FARM_PAUSED_MOUNTED_OFF"] = "파밍 모드가 탈것 탑승 중에 실행되도록 설정되어 있지 않습니다."
L["FARM_PAUSED_TRAVEL_OFF"] = "파밍 모드가 여행 변신 중에 실행되도록 설정되어 있지 않습니다."
L["FARM_PAUSED_ASPECT_OFF_NAMED"] =
	"파밍 모드가 %s 사용 중에 실행되도록 설정되어 있지 않습니다."
L["FARM_PAUSED_GHOST_WOLF_OFF_NAMED"] =
	"파밍 모드가 %s 상태에서 실행되도록 설정되어 있지 않습니다."
L["FARM_PAUSED_COMBAT"] = "전투 중입니다."
L["FARM_PAUSED_CASTING"] = "시전 중입니다."
L["FARM_PAUSED_STEALTHED"] = "은신 중입니다."
L["FARM_PAUSED_LOOTING"] = "전리품 창이 열려 있습니다."
L["FARM_PAUSED_CURSOR"] = "커서에 무언가 들려 있습니다."
L["FARM_PAUSED_OPTIONS"] = "옵션 인터페이스가 열려 있습니다."
L["FARM_PAUSED_WINDOW"] = "창이 열려 있습니다."
L["FARM_PAUSED_TOOLTIP"] = "툴팁을 읽는 중입니다."
L["FARM_PAUSED_TARGET"] = "공격할 수 있는 대상을 선택하고 있습니다."
L["FARM_PAUSED_STANDING_STILL"] = "멈춰 서 있습니다."

L["CLEAR_TRACKING"] = "추적 해제"

L["MENU_ON"] = "켜짐"
L["MENU_OFF"] = "꺼짐"
L["MENU_PERSISTENT_DESCRIPTION"] =
	"죽거나, 변신하거나, 지역을 이동해도 추적을 되돌려 놓습니다."
L["MENU_FARM_DESCRIPTION"] = "이동하는 동안 추적 능력을 순환합니다."
L["MENU_FARM_PAUSED_REASON"] = "일시 중지 이유: %s"
L["MENU_TARGET_DESCRIPTION"] = "대상으로 지정한 생물과 같은 종류를 추적합니다."
L["MENU_TARGET_NOTE"] = "일부 인스턴스 던전에서는 작동하지 않을 수 있습니다."
L["MENU_TOGGLE"] = "전환"
L["MENU_CLICK_RIGHT"] = "오른쪽 클릭"
L["MENU_MORE_FEATURES"] = "추가 기능"
L["MENU_MORE"] = "외 %d개"
L["MENU_FEATURE_COUNT_ON"] = "%d개 켜짐"
L["MENU_FEATURE_COUNT_OFF"] = "%d개 꺼짐"

L["MENU_OPTIONS"] = "Tracking Eye 옵션"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_CYCLE_FARM_ABILITY"] = "파밍 모드 능력 전환"
L["BINDING_TOGGLE_FARM_MODE"] = "파밍 모드 켜기/끄기"
L["BINDING_TOGGLE_TARGET_TRACKING"] = "자동 대상 추적 켜기/끄기"
L["BINDING_NOTHING_TO_CYCLE"] =
	"체크된 파밍 모드 능력이 없습니다. 설정 > 애드온 > Tracking Eye > 파밍 모드 > 능력에서 체크하세요."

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
	"미니맵 추적 메뉴이자 약초와 광석 채집을 위한 자동 전환기입니다. 파밍 중에는 약초 찾기와 광물 찾기를 순환하고, 사망 후에는 추적을 다시 적용하며, 퀘스트 중에는 대상으로 지정한 생물을 추적합니다. 모든 추적 능력을 지원합니다. 채집물을 하나도 놓치지 마세요."
L["OPTIONS_ENABLE_WELCOME"] = "환영 메시지 활성화"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] =
	"Tracking Eye가 로드될 때 대화창에 한 줄짜리 인사말을 출력합니다."
L["OPTIONS_ENABLE_MINIMAP"] = "미니맵 버튼 활성화"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "버튼을 숨겨도 모든 기능이 계속 작동합니다."
L["OPTIONS_MINIMAP_NO_TRACKING"] =
	"이 캐릭터는 아직 추적 능력을 배우지 않아 미니맵 버튼이 숨겨져 있습니다. 추적 능력을 배우면 바로 나타납니다."
L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"] =
	"%s 기능이 켜져 있어 해당 아이콘이 버튼을 대신합니다. 켜는 스위치는 %s 페이지에 있습니다."
L["OPTIONS_HOOK_BLIZZARD"] = "기본 추적 버튼 사용"
L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"] =
	"기본 추적 버튼으로도 Tracking Eye 메뉴가 열립니다. 다른 애드온이 이미 그 버튼을 사용 중이라면 꺼 두세요."
L["OPTIONS_FEATURES_HEADER"] = "기능"

-- Key Bindings

L["OPTIONS_KEYBINDS"] = "단축키 설정"
L["OPTIONS_KEY_SET"] = "단축키 지정"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Tracking Eye 전용 항목이 있는 게임 단축키 목록을 엽니다."
L["OPTIONS_KEYBINDS_DESCRIPTION"] =
	"키 하나로 다음 추적 능력으로 넘어갑니다. 파밍 모드가 꺼져 있어도 작동합니다."
L["OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION"] =
	"미니맵 메뉴를 열지 않고 파밍 모드를 켜거나 끕니다."
L["OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION"] =
	"미니맵 메뉴를 열지 않고 자동 대상 추적을 켜거나 끕니다."

-- Slash Commands

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/te"
L["OPTIONS_COMMAND_DESCRIPTION"] = "이 애드온의 옵션 인터페이스를 엽니다."

-- Persistent Tracking

L["OPTIONS_PERSISTENT_DESCRIPTION"] =
	"다시는 추적을 잃지 마세요. 죽거나, 변신하거나, 지역을 이동해도 곧바로 돌아옵니다."
L["OPTIONS_ENABLE_PERSISTENT"] = "지속 추적 활성화"
L["OPTIONS_ENABLE_PERSISTENT_DESCRIPTION"] =
	"전투에서 벗어날 때까지 기다리므로 전투 중에 전역 재사용 대기시간을 쓰는 일이 없습니다."
L["OPTIONS_FISHING_POLE_FISH_NAMED"] = "%s (%s 장착 시)"
L["OPTIONS_FISHING_POLE_FISH_DESCRIPTION"] = "낚싯대를 해제하면 직접 고른 추적이 돌아옵니다."
L["OPTIONS_CAT_FORM_HUMANOIDS_NAMED"] = "%s: %s (%s 변신 시)"
L["OPTIONS_CAT_FORM_HUMANOIDS_STEALTH_DESCRIPTION"] =
	"은신이 끝날 때까지 기다리며, 변신을 풀면 직접 고른 추적이 돌아옵니다."
L["OPTIONS_BATTLEGROUND_HUMANOIDS_NAMED"] = "%s: 전장에서 %s"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_DESCRIPTION"] =
	"투기장도 포함되며, 나가면 직접 고른 추적이 돌아옵니다."

-- Automatic Target Tracking

L["OPTIONS_TARGET_TRACKING_DESCRIPTION"] =
	"생물을 대상으로 지정하면 같은 종류가 모두 미니맵에 표시됩니다. 퀘스트할 때 아주 좋습니다!"
L["OPTIONS_ENABLE_TARGET_TRACKING"] = "자동 대상 추적 활성화"
L["OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION"] =
	"전투 중에는 전환되지 않으므로 몰려든 적 때문에 추적이 바뀌지 않습니다. 시체에서 전리품을 챙겨도 전환되지 않습니다."

-- Free Placement Mode

L["PLACEMENT_MODE"] = "자유 배치 모드"
L["OPTIONS_PLACEMENT_DESCRIPTION"] =
	"미니맵이 복잡한가요? 추적 아이콘을 떼어 내 화면 어디에든 두세요."
L["OPTIONS_ENABLE_FREE"] = "자유 배치 모드 활성화"
L["OPTIONS_ENABLE_FREE_DESCRIPTION"] =
	"아이콘 위치는 모든 캐릭터가 공유하며, UI를 다시 불러오거나 UI 크기를 바꿔도 유지됩니다."
L["OPTIONS_ICON_SHAPE"] = "아이콘 모양"
L["OPTIONS_ICON_SHAPE_DESCRIPTION"] =
	"원형은 미니맵과 어울리고, 사각형은 행동 단축 버튼 옆에 깔끔하게 놓입니다."
L["OPTIONS_SHAPE_CIRCLE"] = "원형"
L["OPTIONS_SHAPE_SQUARE"] = "사각형"
L["OPTIONS_ICON_SCALE"] = "아이콘 크기"
L["OPTIONS_ICON_SCALE_DESCRIPTION"] =
	"제자리에서 크기가 바뀌므로 아이콘 위치가 그대로 유지됩니다."
L["OPTIONS_ICON_POSITION"] = "아이콘 위치"
L["OPTIONS_RESET"] = "초기화"
L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"] = "아이콘을 화면 가운데로 되돌립니다."

-- Farm Mode

L["TAB_FARM_MODE"] = "파밍 모드"
L["OPTIONS_FARM_MODE_DESCRIPTION"] =
	"약초와 광석을 한 미니맵에서. 파밍 모드가 이동 중에 추적 능력을 번갈아 켜 주니 채집물을 하나도 놓치지 않습니다."
L["OPTIONS_ENABLE_FARM"] = "파밍 모드 활성화"
L["OPTIONS_ENABLE_FARM_DESCRIPTION"] =
	"안전 조건에서 허용하지 않으면 전투 중이나 마을, 인스턴스에서는 알아서 일시 중지됩니다. 이유는 미니맵 메뉴의 파밍 모드 상태에서 확인할 수 있습니다."
L["OPTIONS_SILENCE_TRACKING_SOUNDS"] = "추적 능력 시전 소리 끄기"
L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"] =
	"파밍 모드의 전환만 조용해집니다. 직접 고른 추적은 여전히 소리가 납니다."
L["OPTIONS_ZOOM_MINIMAP_OUT"] = "미니맵 축소"
L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"] =
	"미니맵을 끝까지 축소하면 훨씬 먼 곳의 추적 대상도 표시됩니다."
L["OPTIONS_FARM_ALLOW_WINDOWS"] = "창이 열려 있을 때"
L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"] =
	"세계 지도나 다른 창을 열어 둔 채로 계속 전환하려면 켜세요. 예를 들어 보조 모니터에 띄워 둘 때 유용합니다."
L["OPTIONS_FARM_ALLOW_RESTING"] = "마을 및 여관에서"
L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"] =
	"도시와 여관에는 채집할 것이 없습니다. 그래도 계속 전환하려면 켜세요."
L["OPTIONS_FARM_ALLOW_DUNGEONS"] = "던전 및 공격대에서"
L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"] =
	"던전과 공격대 안에서도 계속 전환하려면 켜세요. 예를 들어 검은바위 나락에서 채광할 때 유용합니다. 깊은굴 지하철도 여기에 포함됩니다."
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"] = "전장 및 투기장에서"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"] =
	"전장에서도 계속 전환하려면 켜세요. 예를 들어 알터랙 계곡에서 약초와 광석을 찾을 때 유용합니다."
L["OPTIONS_FARM_ALLOW_COMBAT"] = "전투 중"
L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"] =
	"전환할 때마다 전역 재사용 대기시간이 듭니다. 전투 중에도 계속 전환하려면 켜세요."
L["OPTIONS_FARM_ALLOW_STEALTH"] = "은신 중"
L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"] =
	"은신은 들키지 않기 위한 것입니다. 그래도 계속 전환하려면 켜세요."
L["OPTIONS_FARM_ALLOW_STANDING_STILL"] = "멈춰 서 있을 때"
L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"] =
	"멈춰 서 있을 때는 보통 먹고, 마시고, 채집하거나 글을 읽는 중입니다. 그래도 계속 전환하려면 켜세요. 앉아 있으면 시전할 때 일어서게 됩니다."
L["OPTIONS_FARM_ALLOW_TARGET"] = "적을 대상으로 지정했을 때"
L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"] =
	"전투를 가늠하는 동안 순환을 멈춥니다. 적을 대상으로 지정한 채로 계속 전환하려면 켜세요."
L["OPTIONS_FARM_ALLOW_TOOLTIP"] = "툴팁을 읽을 때"
L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"] =
	"무언가에 마우스를 올려 두는 동안 순환을 멈춰, 읽는 도중에 시전되지 않게 합니다. 계속 전환하려면 켜세요."
L["OPTIONS_FARM_MOVEMENT_CONDITIONS"] = "이동 조건"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"] =
	"탈것을 타든, 걸어서든, 직업 고유의 이동 형태로든 원하는 방식으로 파밍하세요. 체크한 상태라면 언제든 파밍 모드가 순환합니다."
L["OPTIONS_FARM_SAFETY_CONDITIONS"] = "안전 조건"
L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"] =
	"파밍 모드는 다음 각 상황에서 스스로 일시 정지합니다. 켜 두면 그 상황에서도 계속 순환합니다."
L["OPTIONS_FARM_MOUNTED"] = "탈것 탑승"
L["OPTIONS_FARM_MOUNTED_DESCRIPTION"] = "채집물 앞에서 내리면 채집하는 동안 순환이 기다립니다."
L["OPTIONS_FARM_NOT_MOUNTED"] = "탈것 미탑승"
L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"] =
	"채집하거나 음식을 먹으려고 멈추면 다시 움직일 때까지 순환이 기다립니다."
L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"] = "%s: 여행 변신"
L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"] = "%s도 포함됩니다."
L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"] = "%s 및 %s도 포함됩니다."
L["OPTIONS_FARM_CLASS_STATE"] = "%s: %s"
L["OPTIONS_FARM_CHEETAH_DESCRIPTION"] = "다른 조건과 마찬가지로 이동하는 동안에만 순환합니다."
L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"] =
	"파티 전체가 같은 속도로 따라오는 파티 채집 때 유용합니다."
L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"] = "첫 탈것을 얻기 전 채집하러 다닐 때 좋습니다."
L["OPTIONS_CYCLE_SPEED"] = "순환 속도"
L["OPTIONS_CYCLE_SPEED_DESCRIPTION"] =
	"전환할 때마다 전역 재사용 대기시간이 들기 때문에, 순환이 느릴수록 직접 시전하는 주문과 덜 겹칩니다."
L["OPTIONS_FARM_ABILITIES"] = "파밍 모드 능력"
L["TAB_FARM_ABILITIES"] = "능력"
L["OPTIONS_FARM_ABILITIES_DESCRIPTION"] =
	"찾고 싶은 것을 체크하세요. 파밍 모드는 이 캐릭터가 아는 체크된 능력을 모두 순환하고 나머지는 건너뜁니다."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"%s 기능이 꺼져 있어 이 설정은 사용되지 않습니다. 켜는 스위치는 %s 페이지에 있습니다."
L["OPTIONS_FARM_GROUP_GENERAL"] = "전문 기술 및 종족 특성"
L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"] =
	"%s 상태에서만 순환하며, 이 상태는 탈것 미탑승으로 간주됩니다."
L["OPTIONS_FARM_PERSISTENT"] = "지속 추적 능력 포함"
L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"] =
	"아래에서 함께 체크되어 있어도 두 번 나오지 않습니다. 자동 대상 추적은 이 자리에 대상의 종류를 대신 넣습니다."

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

L["MATCH_HERB"] = "약초학;약초 채집;약초채집"
L["MATCH_MINE"] = "채광"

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

L["MSG_FORMAT_LOCKED"] = "도적 여러분! %s, 위치 %s, %s (%s)."
L["MSG_FORMAT_HERB"] = "약초채집가 여러분! %s, 위치 %s, %s (%s)."
L["MSG_FORMAT_MINE"] = "광부 여러분! %s, 위치 %s, %s (%s)."

L["CHAT_TOO_LONG"] =
	"이 알림은 채팅에 비해 너무 길어서 게임이 보내지 않습니다. Enter를 누르기 전에 줄여주세요."

-- Options

L["TAB_COME_AND_GET_IT"] = "Come & Get It"
L["OPTIONS_COME_AND_GET_IT_DESCRIPTION"] =
	"채집할 수 없는 약초, 캘 수 없는 광맥, 아니면 주변에 도적도 없는데 잠겨 있는 보물 상자를 발견하셨나요? 우클릭하면 Come & Get It이 좌표를 공유하거나 널리 알릴 수 있는 메시지를 만들어 줍니다. 영웅이 되는 일이 이렇게 쉬웠던 적은 없습니다."
L["OPTIONS_ENABLE_COME_AND_GET_IT"] = "Come & Get It 활성화"
L["OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION"] =
	"전투 중이나 인스턴스에서는 작동하지 않으므로, 전투 도중 대화창이 키보드 입력을 가로채는 일이 없습니다."
L["OPTIONS_OUTPUT_NAME"] = "기본 출력"
L["OPTIONS_OUTPUT_DESCRIPTION"] =
	"길드는 레이어나 지역에 상관없이 접속 중인 모든 길드원에게 전달됩니다."
L["OPTIONS_OUTPUT_NOTE"] = "%s 채널은 같은 레이어에 있는 플레이어에게만 전달됩니다."
L["OPTIONS_OUTPUT_CHANNEL1"] = "지역 (/1)"
L["SAMPLE_EXAMPLE"] = "예시"
L["LOADING_ITEM"] = "ID 불러오는 중: %d"

--------------------------------------------------------------------------------
-- Feedback & Support
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "Tracking Eye의 레벨 업을 도와주세요"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"이 애드온은 이 게임을 사랑하고 모두가 최대한 즐겁게 플레이하기를 바라는 플레이어들이 만들었습니다. 후원을 요청하는 일은 절대 없을 것입니다. 우리의 작업이 여러분의 게임을 조금이라도 더 낫게 만든다는 사실이 진정한 보람입니다. 그렇다면 꼭 이야기를 들려주세요!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"더 많은 플레이어에게 다가갈 수 있도록 도와주실 수 있는 몇 가지 방법을 소개합니다."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 피드백 공유: 버그를 발견했거나 아이디어가 있으신가요? Discord에서 알려 주세요. 여러분의 피드백은 애드온을 개선하는 데 도움이 되며, 풀 리퀘스트는 언제나 환영합니다."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 친구에게 소개: 이 애드온을 좋아할 만한 분을 알고 계신가요? 그분께 알려 주세요. 입소문은 더 많은 플레이어가 좋은 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• CurseForge에서 즐겨찾기: 아래 CurseForge 링크를 열고 로그인한 다음, Download 버튼 아래의 별을 클릭하세요. 즐겨찾기는 더 많은 플레이어가 이 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• GitHub에서 Star 누르기: 아래 GitHub 링크를 열고 로그인한 다음, 오른쪽 위의 Star를 클릭하세요. Star는 프로젝트가 더 많은 무료 개발 도구를 지원받는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_THANKS"] = "Tracking Eye를 선택해 주셔서 감사합니다!"

L["OPTIONS_FEEDBACK"] = "피드백 및 지원"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "피드백 및 지원 링크"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "링크를 복사하려면 해당 상자를 클릭한 다음 Ctrl+A와 Ctrl+C를 누르세요."
L["OPTIONS_VERSION"] = "버전 %s"
