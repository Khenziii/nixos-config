local change_wallpaper = "~/.config/hypr/external/swww/set-random-wallpaper.sh"

hl.env("SWWW_TRANSITION", "wipe")
hl.env("SWWW_TRANSITION_STEP", "255")
hl.env("SWWW_TRANSITION_DURATION", "2")
hl.env("SWWW_TRANSITION_FPS", "144")
hl.env("SWWW_TRANSITION_ANGLE", "45")
hl.env("SWWW_TRANSITION_BEZIER", "0.75,0,0.30,1")

-- `sleep 3` is necessary, because we need to give the daemon
-- some time to correctly initialize & start accepting requests.
-- hl.exec(string.format("sleep 3 && %s", change_wallpaper), { once = true })

hl.bind("SUPER + W", hl.dsp.exec_cmd(change_wallpaper))
