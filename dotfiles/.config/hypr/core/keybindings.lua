-- TODO: confirm that this works

local terminal = "kitty"
local safety_terminal = "konsole"
local browser = "firefox"
local lock = "swaylock"

-- Apps
hl.bind("SUPER + T", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + K", hl.dsp.exec_cmd(safety_terminal))
hl.bind("SUPER + F", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + A", hl.dsp.exec_cmd(lock))
hl.bind("SUPER + Y", hl.dsp.exec_cmd("chvt 1"))

-- Window management
hl.bind("SUPER + E", hl.dsp.layout("togglesplit"))
hl.bind("SUPER + H", function()
	local ws = hl.get_active_workspace()
	if ws then
		hl.dispatch(hl.dsp.focus({ workspace = ws.id - 1 }))
	end
end)
hl.bind("SUPER + L", function()
	local ws = hl.get_active_workspace()
	if ws then
		hl.dispatch(hl.dsp.focus({ workspace = ws.id + 1 }))
	end
end)
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + J", hl.dsp.window.fullscreen({ mode = 0 }))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("CTRL + L", function()
	local ws = hl.get_active_workspace()
	if ws then
		hl.dispatch(hl.dsp.window.move({ workspace = ws.id + 1 }))
	end
end)
hl.bind("CTRL + H", function()
	local ws = hl.get_active_workspace()
	if ws then
		hl.dispatch(hl.dsp.window.move({ workspace = ws.id - 1 }))
	end
end)
-- hl.bind("SHIFT + L", hl.dsp.focus({ direction = "r" }))
-- hl.bind("SHIFT + H", hl.dsp.focus({ direction = "l" }))
-- hl.bind("SHIFT + J", hl.dsp.focus({ direction = "d" }))
-- hl.bind("SHIFT + K", hl.dsp.focus({ direction = "u" }))
-- hl.bind("SUPER + L", hl.dsp.window.move({ direction = "r" }))
-- hl.bind("SUPER + H", hl.dsp.window.move({ direction = "l" }))
-- hl.bind("SUPER + J", hl.dsp.window.move({ direction = "d" }))
-- hl.bind("SUPER + K", hl.dsp.window.move({ direction = "u" }))
