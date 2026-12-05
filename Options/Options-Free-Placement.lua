local _, ns = ...

local L = ns.L
local Kit = ns.OptionsKit

--[[
    Icon Shape, Icon Size and Icon Position only ever affect ns.freeFrame, which
    ApplyMinimapButton hides whenever freePlacement is off, so all three are
    sub-options of Enable Free Placement Mode and collapse with it.
]]
local function Hidden()
	return not (ns.db and ns.db.global.freePlacement)
end

--------------------------------------------------------------------------------
-- Free Placement Mode Panel
--------------------------------------------------------------------------------

-- Page order: the description, the switch, then Icon Shape, Icon Size and Icon Position, which hide while it is off.
function ns.BuildFreePlacementOptions()
	local args = {
		descFree = Kit.Desc(L["OPTIONS_PLACEMENT_DESCRIPTION"], 1),
		spaceFree = Kit.Spacer(2),
		enableFree = Kit.FeatureSwitch("freePlacement", 3),

		iconShapeRow = Kit.SubLabelRow(3.1, Hidden, L["OPTIONS_ICON_SHAPE"], {
			type = "select",
			desc = L["OPTIONS_ICON_SHAPE_DESCRIPTION"],
			style = "dropdown",
			values = {
				[ns.SHAPES.CIRCLE] = L["OPTIONS_SHAPE_CIRCLE"],
				[ns.SHAPES.SQUARE] = L["OPTIONS_SHAPE_SQUARE"],
			},
			get = function()
				return ns.db and ns.db.global.freeIconShape
			end,
			set = function(_, value)
				if ns.db then
					ns.db.global.freeIconShape = value
				end
				ns.UpdateFreeFrameShape()
				ns.RefreshSettings()
			end,
		}),

		iconScaleRow = Kit.SubLabelRow(3.2, Hidden, L["OPTIONS_ICON_SCALE"], {
			type = "range",
			desc = L["OPTIONS_ICON_SCALE_DESCRIPTION"],
			min = 0.25,
			max = 3.0,
			step = 0.05,
			isPercent = true,
			get = function()
				return ns.db and ns.db.global.freeIconScale
			end,
			set = function(_, value)
				if ns.db then
					ns.db.global.freeIconScale = value
				end
				ns.UpdateFreeFrameScale()
				ns.RefreshSettings()
			end,
		}),

		-- Reset only: the icon still drags freely. Gray until it has been moved. The button keeps its own name, so it is a SubRow, not a SubLabelRow.
		iconPositionRow = Kit.SubRow(3.3, Hidden, {
			Kit.Label(
				Kit.SubLabel(L["OPTIONS_ICON_POSITION"]),
				nil,
				Kit.SUB_LABEL_WIDTH,
				L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"]
			),
			{
				type = "execute",
				name = L["OPTIONS_RESET"],
				desc = L["OPTIONS_ICON_POSITION_RESET_DESCRIPTION"],
				width = Kit.CONTROL_WIDTH,
				disabled = function()
					return not (ns.db and ns.db.global.freePos)
				end,
				func = function()
					ns.ResetFreeFramePosition()
					ns.RefreshSettings()
				end,
			},
		}),
	}
	return {
		type = "group",
		name = L["PLACEMENT_MODE"],
		args = args,
	}
end
