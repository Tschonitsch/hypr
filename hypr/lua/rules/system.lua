--     _____           _                              _           
--    /  ___|         | |                            | |          
--    \ `--. _   _ ___| |_ ___ _ __ ___    _ __ _   _| | ___  ___ 
--     `--. \ | | / __| __/ _ \ '_ ` _ \  | '__| | | | |/ _ \/ __|
--    /\__/ / |_| \__ \ ||  __/ | | | | | | |  | |_| | |  __/\__ \
--    \____/ \__, |___/\__\___|_| |_| |_| |_|   \__,_|_|\___||___/
--            __/ |                                               
--           |___/                                                

-- ---------- rules ----------
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = "20 monitor_h-120",
    float = true,
})
-- ---------- rules ----------
