--!strict
--[[
	Shared HUD placement for PC and compact mobile viewports.
	Keeps objective, compass, hint, and hotbar readable on short screens.
]]

local HudLayout = {}

function HudLayout.viewport(): Vector2
	local cam = workspace.CurrentCamera
	if cam then
		return cam.ViewportSize
	end
	return Vector2.new(1280, 720)
end

function HudLayout.isCompact(): boolean
	local view = HudLayout.viewport()
	return view.Y < 520 or view.X < 860
end

function HudLayout.prepareGui(gui: ScreenGui)
	gui.IgnoreGuiInset = false
	gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	gui.ClipToDeviceSafeArea = true
end

function HudLayout.bind(life: any, apply: () -> ())
	apply()
	local function hook(cam: Camera?)
		if cam then
			life:Connect(cam:GetPropertyChangedSignal("ViewportSize"), apply)
		end
	end
	hook(workspace.CurrentCamera)
	life:Connect(workspace:GetPropertyChangedSignal("CurrentCamera"), function()
		hook(workspace.CurrentCamera)
		apply()
	end)
end

return HudLayout
