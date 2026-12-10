local L = LibStub("AceLocale-3.0"):NewLocale("TrackingEye", "zhCN")
if not L then
	return
end

L["ADDON_TITLE"] = "Tracking Eye" -- Full Name
L["ADDON_SHORT_NAME"] = "Tracking Eye" -- Short Name

--------------------------------------------------------------------------------
-- Printed Messages
--------------------------------------------------------------------------------

L["CHAT_LOADED"] =
	"版本 %s。设置（包含禁用此消息的选项）位于 设置选项 > 插件 > Tracking Eye。喜欢这个插件？告诉您的朋友，在 CurseForge 上收藏它，或在 GitHub 上给它点 Star。(="
L["CHAT_OPTIONS_IN_COMBAT"] = "出于安全考虑，战斗中无法打开选项界面。"
L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "出于安全考虑，战斗中无法打开快捷键列表。"
L["KEY_BINDINGS_LOCATION"] = "打开游戏菜单，点击%s，再点击%s，然后找到 Tracking Eye 分类。"

--------------------------------------------------------------------------------
-- Come & Get It Handover
--------------------------------------------------------------------------------

--[[
    Handover-Kit's popups. {old} is Come & Get It, {new} is Tracking Eye and
    {keys} is Ctrl+C or Cmd+C; keep each {word} as written, in any order.
]]

L["HANDOVER_TAKEN_OVER"] = "{old} 现已并入 {new}。您的所有设置均已迁移，{old} 已被禁用。"
L["HANDOVER_DISABLED_AGAIN"] = "{old} 现已并入 {new}，因此已再次将其禁用。"
L["HANDOVER_RELOAD"] = "现在重载界面以完成？"
L["HANDOVER_RELOAD_NOW"] = "立即重载"
L["HANDOVER_LATER"] = "稍后"
L["HANDOVER_INSTALL"] = "{old} 现已并入 {new}。安装 {new} 以继续获得更新。"
L["HANDOVER_COPY_HINT"] = "按 {keys} 复制链接。"
L["HANDOVER_OKAY"] = "确定"

--------------------------------------------------------------------------------
-- Feature Names
--------------------------------------------------------------------------------

L["PERSISTENT_TRACKING"] = "持久追踪"
L["TARGET_TRACKING"] = "自动目标追踪"

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

L["FARM_STATUS"] = "采集模式状态"
L["FARM_STATUS_ACTIVE"] = "运行中"
L["FARM_STATUS_PAUSED"] = "已暂停"
L["MENU_TRACKING_NOW"] = "当前追踪"
L["MENU_TRACKING_NONE"] = "无"
L["MENU_CYCLE_EVERY"] = "每 %s 秒"

L["FARM_PAUSED_DEAD"] = "您已死亡。"
L["FARM_PAUSED_TAXI"] = "正在飞行路线上。"
L["FARM_PAUSED_INSTANCE"] = "位于副本内。"
L["FARM_PAUSED_RESTING"] = "位于城镇或旅店。"
L["FARM_PAUSED_NO_ABILITIES"] = "未勾选任何采集模式技能。"
L["FARM_PAUSED_NOT_LEARNED"] = "您尚未学会任何已勾选的采集模式技能。"
L["FARM_PAUSED_CAT_FORM_NAMED"] = "%s追踪只在%s下循环。"
L["FARM_PAUSED_NO_STATES"] = "未勾选任何移动条件。"
L["FARM_PAUSED_NOT_MOUNTED"] = "未骑乘。"
L["FARM_PAUSED_NOT_TRAVEL"] = "未处于旅行类形态。"
L["FARM_PAUSED_NOT_ASPECT_NAMED"] = "未使用%s。"
L["FARM_PAUSED_NOT_GHOST_WOLF_NAMED"] = "未处于%s形态。"
L["FARM_PAUSED_NOT_MOUNTED_TRAVEL"] = "未骑乘，也未处于旅行类形态。"
L["FARM_PAUSED_NOT_MOUNTED_ASPECT_NAMED"] = "未骑乘，也未使用%s。"
L["FARM_PAUSED_NOT_MOUNTED_GHOST_WOLF_NAMED"] = "未骑乘，也未处于%s形态。"
L["FARM_PAUSED_MOUNTED_OFF"] = "采集模式未设置为在骑乘时运行。"
L["FARM_PAUSED_TRAVEL_OFF"] = "采集模式未设置为在旅行类形态下运行。"
L["FARM_PAUSED_ASPECT_OFF_NAMED"] = "采集模式未设置为在%s下运行。"
L["FARM_PAUSED_GHOST_WOLF_OFF_NAMED"] = "采集模式未设置为在%s形态下运行。"
L["FARM_PAUSED_COMBAT"] = "正在战斗中。"
L["FARM_PAUSED_CASTING"] = "正在施法。"
L["FARM_PAUSED_STEALTHED"] = "处于潜行状态。"
L["FARM_PAUSED_LOOTING"] = "拾取窗口已打开。"
L["FARM_PAUSED_CURSOR"] = "光标上有东西。"
L["FARM_PAUSED_OPTIONS"] = "选项界面已打开。"
L["FARM_PAUSED_WINDOW"] = "有窗口已打开。"
L["FARM_PAUSED_TOOLTIP"] = "正在查看提示信息。"
L["FARM_PAUSED_TARGET"] = "正以可攻击的单位为目标。"
L["FARM_PAUSED_STANDING_STILL"] = "正站着不动。"

L["CLEAR_TRACKING"] = "清除追踪"

L["MENU_ON"] = "开启"
L["MENU_OFF"] = "关闭"
L["MENU_PERSISTENT_DESCRIPTION"] = "死亡、变形或切换区域后，自动恢复您的追踪。"
L["MENU_FARM_DESCRIPTION"] = "在旅途中循环切换您的追踪技能。"
L["MENU_FARM_PAUSED_REASON"] = "暂停原因：%s"
L["MENU_TARGET_DESCRIPTION"] = "追踪您所选目标的同类生物。"
L["MENU_TARGET_NOTE"] = "可能无法在所有副本中生效。"
L["MENU_TOGGLE"] = "切换"
L["MENU_CLICK_RIGHT"] = "右键"
L["MENU_MORE_FEATURES"] = "更多功能"
L["MENU_MORE"] = "还有 %d 项"
L["MENU_FEATURE_COUNT_ON"] = "%d 项开启"
L["MENU_FEATURE_COUNT_OFF"] = "%d 项关闭"

L["MENU_OPTIONS"] = "Tracking Eye 选项"

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

L["BINDING_CYCLE_FARM_ABILITY"] = "切换采集模式技能"
L["BINDING_TOGGLE_FARM_MODE"] = "开关采集模式"
L["BINDING_TOGGLE_TARGET_TRACKING"] = "开关自动目标追踪"
L["BINDING_NOTHING_TO_CYCLE"] =
	"未勾选任何采集模式技能。请在 设置选项 > 插件 > Tracking Eye > 采集模式 > 技能 中勾选。"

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
	"小地图追踪菜单，也是草药和矿石采集的自动切换器。在采集时循环寻找草药和寻找矿物，在死亡后恢复追踪，并在做任务时追踪您所选目标的同类生物。支持所有追踪技能。不再错过任何采集点。"
L["OPTIONS_ENABLE_WELCOME"] = "启用欢迎消息"
L["OPTIONS_ENABLE_WELCOME_DESCRIPTION"] = "Tracking Eye 加载时在聊天中显示一行欢迎语。"
L["OPTIONS_ENABLE_MINIMAP"] = "启用小地图按钮"
L["OPTIONS_ENABLE_MINIMAP_DESCRIPTION"] = "隐藏按钮后，所有功能照常运行。"
L["OPTIONS_MINIMAP_NO_TRACKING"] =
	"该角色尚未学会任何追踪技能，因此小地图按钮保持隐藏。学会一个追踪技能后它就会出现。"
L["OPTIONS_ENABLE_MINIMAP_FREE_STATUS"] =
	"%s 已开启，因此它的图标取代了按钮。它的开关位于 %s 页面。"
L["OPTIONS_HOOK_BLIZZARD"] = "使用默认追踪按钮"
L["OPTIONS_HOOK_BLIZZARD_DESCRIPTION"] =
	"默认追踪按钮也会打开 Tracking Eye 菜单。如果其他插件已在使用该按钮，请保持关闭。"
L["OPTIONS_FEATURES_HEADER"] = "功能"

-- Key Bindings

L["OPTIONS_KEYBINDS"] = "快捷键"
L["OPTIONS_KEY_SET"] = "设置按键"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "打开游戏的快捷键列表，Tracking Eye 在其中有专属分类。"
L["OPTIONS_KEYBINDS_DESCRIPTION"] = "一键跳到下一个追踪技能，即使采集模式已关闭也能使用。"
L["OPTIONS_KEYBINDS_TOGGLE_FARM_DESCRIPTION"] = "无需打开小地图菜单即可开启或关闭采集模式。"
L["OPTIONS_KEYBINDS_TOGGLE_TARGET_DESCRIPTION"] =
	"无需打开小地图菜单即可开启或关闭自动目标追踪。"

-- Slash Commands

L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/te"
L["OPTIONS_COMMAND_DESCRIPTION"] = "打开此插件的选项界面。"

-- Persistent Tracking

L["OPTIONS_PERSISTENT_DESCRIPTION"] =
	"再也不会丢失追踪。死亡、变形或切换区域后，它都会立即恢复。"
L["OPTIONS_ENABLE_PERSISTENT"] = "启用持久追踪"
L["OPTIONS_ENABLE_PERSISTENT_DESCRIPTION"] =
	"会等到您脱离战斗再施放，绝不会在战斗中占用公共冷却时间。"
L["OPTIONS_FISHING_POLE_FISH_NAMED"] = "%s（装备%s时）"
L["OPTIONS_FISHING_POLE_FISH_DESCRIPTION"] = "收起鱼竿后，您自己选择的追踪会恢复。"
L["OPTIONS_CAT_FORM_HUMANOIDS_NAMED"] = "%s：%s（变为%s时）"
L["OPTIONS_CAT_FORM_HUMANOIDS_STEALTH_DESCRIPTION"] =
	"会等到您脱离潜行，离开该形态后您自己选择的追踪会恢复。"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_NAMED"] = "%s：在战场中%s"
L["OPTIONS_BATTLEGROUND_HUMANOIDS_DESCRIPTION"] =
	"竞技场也算在内，离开后您自己选择的追踪会恢复。"

-- Automatic Target Tracking

L["OPTIONS_TARGET_TRACKING_DESCRIPTION"] =
	"选中一个生物，小地图上就会亮起它的所有同类。非常适合做任务！"
L["OPTIONS_ENABLE_TARGET_TRACKING"] = "启用自动目标追踪"
L["OPTIONS_ENABLE_TARGET_TRACKING_DESCRIPTION"] =
	"战斗中绝不切换，增援的怪物抢不走您的追踪。拾取尸体也不会触发切换。"

-- Free Placement Mode

L["PLACEMENT_MODE"] = "自由移动模式"
L["OPTIONS_PLACEMENT_DESCRIPTION"] = "小地图太拥挤？把追踪图标拖出来，放在屏幕上任意位置。"
L["OPTIONS_ENABLE_FREE"] = "启用自由移动模式"
L["OPTIONS_ENABLE_FREE_DESCRIPTION"] =
	"它的位置由您的所有角色共用，重载界面或调整界面缩放后也会保持不变。"
L["OPTIONS_ICON_SHAPE"] = "图标形状"
L["OPTIONS_ICON_SHAPE_DESCRIPTION"] = "圆形与小地图相配；方形可以整齐地放在动作条按钮旁边。"
L["OPTIONS_SHAPE_CIRCLE"] = "圆形"
L["OPTIONS_SHAPE_SQUARE"] = "方形"
L["OPTIONS_ICON_SCALE"] = "图标大小"
L["OPTIONS_ICON_SCALE_DESCRIPTION"] = "原地缩放，图标会保持在原来的位置。"
L["OPTIONS_ICON_POSITION"] = "图标位置"
L["OPTIONS_RESET"] = "重置"
L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"] = "将图标放回屏幕中央。"

-- Farm Mode

L["TAB_FARM_MODE"] = "采集模式"
L["OPTIONS_FARM_MODE_DESCRIPTION"] =
	"草药和矿石尽在同一张小地图上。采集模式会在您旅行时轮换追踪技能，不放过任何一个采集点。"
L["OPTIONS_ENABLE_FARM"] = "启用采集模式"
L["OPTIONS_ENABLE_FARM_DESCRIPTION"] =
	"在战斗中、城镇里和副本内会自动暂停，除非您在安全条件中允许。小地图菜单中的采集模式状态会显示原因。"
L["OPTIONS_SILENCE_TRACKING_SOUNDS"] = "静音追踪技能的施法音效"
L["OPTIONS_SILENCE_TRACKING_SOUNDS_DESCRIPTION"] =
	"只有采集模式自己的切换会静音。您亲自选择的追踪仍会发出声音。"
L["OPTIONS_ZOOM_MINIMAP_OUT"] = "缩小小地图"
L["OPTIONS_ZOOM_MINIMAP_OUT_DESCRIPTION"] = "小地图缩到最小后，能显示远得多的已追踪资源点。"
L["OPTIONS_FARM_ALLOW_WINDOWS"] = "窗口打开时"
L["OPTIONS_FARM_ALLOW_WINDOWS_DESCRIPTION"] =
	"开启后，打开世界地图或其他窗口时仍会继续轮换，例如放在第二台显示器上时。"
L["OPTIONS_FARM_ALLOW_RESTING"] = "在城镇和旅店中"
L["OPTIONS_FARM_ALLOW_RESTING_DESCRIPTION"] =
	"城市和旅店里没有可采集的东西。开启后仍会在那里继续轮换。"
L["OPTIONS_FARM_ALLOW_DUNGEONS"] = "在地下城和团队副本中"
L["OPTIONS_FARM_ALLOW_DUNGEONS_DESCRIPTION"] =
	"开启后在地下城和团队副本中仍会继续轮换，例如在黑石深渊采矿时。矿道地铁也算在内。"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS"] = "在战场和竞技场中"
L["OPTIONS_FARM_ALLOW_BATTLEGROUNDS_DESCRIPTION"] =
	"开启后在战场中仍会继续轮换，例如在奥特兰克山谷寻找草药和矿石时。"
L["OPTIONS_FARM_ALLOW_COMBAT"] = "战斗中"
L["OPTIONS_FARM_ALLOW_COMBAT_DESCRIPTION"] =
	"每次切换都会占用一次公共冷却时间。开启后战斗中仍会继续轮换。"
L["OPTIONS_FARM_ALLOW_STEALTH"] = "潜行时"
L["OPTIONS_FARM_ALLOW_STEALTH_DESCRIPTION"] = "潜行是为了不被发现。开启后仍会继续轮换。"
L["OPTIONS_FARM_ALLOW_STANDING_STILL"] = "站着不动时"
L["OPTIONS_FARM_ALLOW_STANDING_STILL_DESCRIPTION"] =
	"站着不动时，您通常在进食、喝水、采集或阅读。开启后仍会继续轮换；如果您坐着，施法会让您站起来。"
L["OPTIONS_FARM_ALLOW_TARGET"] = "以敌人为目标时"
L["OPTIONS_FARM_ALLOW_TARGET_DESCRIPTION"] =
	"在您评估战斗时暂停循环。开启后以敌人为目标时仍会继续轮换。"
L["OPTIONS_FARM_ALLOW_TOOLTIP"] = "查看提示信息时"
L["OPTIONS_FARM_ALLOW_TOOLTIP_DESCRIPTION"] =
	"鼠标悬停在物体上时暂停循环，免得阅读中途施法。开启后仍会继续轮换。"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS"] = "移动条件"
L["OPTIONS_FARM_MOVEMENT_CONDITIONS_DESCRIPTION"] =
	"随心采集，无论是骑乘、步行还是使用本职业的旅行形态。采集模式会在您勾选的任一状态下循环。"
L["OPTIONS_FARM_SAFETY_CONDITIONS"] = "安全条件"
L["OPTIONS_FARM_SAFETY_CONDITIONS_DESCRIPTION"] =
	"采集模式会在以下每种情况下自动暂停。开启其中一项即可在该情况下继续循环。"
L["OPTIONS_FARM_MOUNTED"] = "骑乘时"
L["OPTIONS_FARM_MOUNTED_DESCRIPTION"] = "在采集点下马后，循环会等您采集完毕。"
L["OPTIONS_FARM_NOT_MOUNTED"] = "未骑乘"
L["OPTIONS_FARM_NOT_MOUNTED_DESCRIPTION"] = "停下来采集或进食时，循环会等您继续前进。"
L["OPTIONS_FARM_TRAVEL_FORMS_NAMED"] = "%s：旅行类形态"
L["OPTIONS_FARM_TRAVEL_FORMS_ONE_DESCRIPTION"] = "%s也算在内。"
L["OPTIONS_FARM_TRAVEL_FORMS_TWO_DESCRIPTION"] = "%s和%s也算在内。"
L["OPTIONS_FARM_CLASS_STATE"] = "%s：%s"
L["OPTIONS_FARM_CHEETAH_DESCRIPTION"] = "只在您移动时循环，和其他条件一样。"
L["OPTIONS_FARM_PACK_GROUP_DESCRIPTION"] = "适合组队跑图采集，全队都能跟上您的速度。"
L["OPTIONS_FARM_GHOST_WOLF_DESCRIPTION"] = "获得第一匹坐骑之前跑图采集的好帮手。"
L["OPTIONS_CYCLE_SPEED"] = "循环速度"
L["OPTIONS_CYCLE_SPEED_DESCRIPTION"] =
	"每次切换都会占用一次公共冷却时间，因此循环越慢，越少干扰您自己的施法。"
L["OPTIONS_FARM_ABILITIES"] = "采集模式技能"
L["TAB_FARM_ABILITIES"] = "技能"
L["OPTIONS_FARM_ABILITIES_DESCRIPTION"] =
	"勾选您想找的东西。采集模式会循环此角色已掌握的所有勾选技能，并跳过其余技能。"
L["OPTIONS_FEATURE_OFF_STATUS"] = "%s 已关闭，因此这些设置不会生效。它的开关位于 %s 页面。"
L["OPTIONS_FARM_GROUP_GENERAL"] = "专业与种族特长"
L["OPTIONS_FARM_CAT_FORM_NOTE_NAMED"] = "只在%s下循环，该形态算作未骑乘。"
L["OPTIONS_FARM_PERSISTENT"] = "包含持久追踪技能"
L["OPTIONS_FARM_PERSISTENT_DESCRIPTION"] =
	"即使下方也已勾选，它也绝不会出现两次。自动目标追踪会用追踪您目标同类的技能替代它。"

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

L["MATCH_HERB"] = "草药学"
L["MATCH_MINE"] = "采矿"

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

L["MSG_FORMAT_LOCKED"] = "潜行者们！%s，坐标 %s, %s（%s）。"
L["MSG_FORMAT_HERB"] = "草药师们！%s，坐标 %s, %s（%s）。"
L["MSG_FORMAT_MINE"] = "矿工们！%s，坐标 %s, %s（%s）。"

L["CHAT_TOO_LONG"] = "这条消息对聊天来说太长，游戏不会发送。请在按下回车前缩短它。"

-- Options

L["TAB_COME_AND_GET_IT"] = "Come & Get It"
L["OPTIONS_COME_AND_GET_IT_DESCRIPTION"] =
	"发现了采不了的草药、挖不了的矿脉，或是一个上了锁的宝箱，附近却没有潜行者？右键点击它，Come & Get It 就会生成一条消息，供您分享或广播坐标。当英雄从未如此轻松。"
L["OPTIONS_ENABLE_COME_AND_GET_IT"] = "启用 Come & Get It"
L["OPTIONS_ENABLE_COME_AND_GET_IT_DESCRIPTION"] =
	"在战斗中和副本内保持安静，聊天框绝不会在战斗中抢走您的键盘输入。"
L["OPTIONS_OUTPUT_NAME"] = "默认输出"
L["OPTIONS_OUTPUT_DESCRIPTION"] =
	"公会频道会送达所有在线的公会成员，无论其位于哪个位面或区域。"
L["OPTIONS_OUTPUT_NOTE"] = "%s 只能送达与您处于同一位面的玩家。"
L["OPTIONS_OUTPUT_CHANNEL1"] = "本地 (/1)"
L["SAMPLE_EXAMPLE"] = "示例"
L["LOADING_ITEM"] = "正在加载 ID：%d"

--------------------------------------------------------------------------------
-- Feedback & Support
--------------------------------------------------------------------------------

L["OPTIONS_LEVEL_UP_TITLE"] = "帮助 Tracking Eye 升级"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"这个插件由热爱这款游戏、希望让每个人都玩得尽可能开心的玩家打造。我们永远不会请求捐款。真正的满足感来自知道我们的工作让您的游戏变得更好一点。如果确实如此，我们很想听听您的想法！"
L["OPTIONS_LEVEL_UP_WAYS"] = "您可以通过以下几种方式帮助我们触达更多玩家。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享反馈：发现了错误或有新点子？请在 Discord 上告诉我们。您的反馈能帮助我们改进插件，也随时欢迎提交拉取请求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告诉朋友：认识可能会喜欢这个插件的人吗？把它介绍给他们吧。口碑能帮助更多玩家发现优秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：打开下方的 CurseForge 链接，登录后点击 Download 按钮下方的星标。收藏能帮助更多玩家发现这个插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上点 Star：打开下方的 GitHub 链接，登录后点击右上角的 Star。Star 能帮助项目获得更多免费开发者工具的资格。"
L["OPTIONS_LEVEL_UP_THANKS"] = "感谢您选择 Tracking Eye！"

L["OPTIONS_FEEDBACK"] = "反馈与支持"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "反馈与支持链接"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要复制链接，请点击其输入框，然后按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"
