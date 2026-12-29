hl.on("hyprland.start", function()
	-- Applications
	hl.exec_cmd("spotify")
	hl.exec_cmd("discord")
	hl.exec_cmd("firefox")
	hl.exec_cmd("kitty")

	-- Background Tasks
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("lxsession")
	hl.exec_cmd("~/.config/activitywatch/scripts/start-aw.sh")

	-- Settings
	hl.exec_cmd("xhost +SI:localuser:root")
end)
