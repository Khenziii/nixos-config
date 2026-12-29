hl.env("HYPRSHOT_DIR", "./Pictures/Screenshots")

hl.bind("SUPER + S", hl.dsp.exec_cmd("hyprshot --mode region"))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot --mode region"))

