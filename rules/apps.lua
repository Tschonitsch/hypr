--     _   ___ _   _                      _
--    | | / (_) | | |                    | |
--    | |/ / _| |_| |_ _   _   _ __ _   _| | ___  ___
--    |    \| | __| __| | | | | '__| | | | |/ _ \/ __|
--    | |\  \ | |_| |_| |_| | | |  | |_| | |  __/\__ \
--    \_| \_/_|\__|\__|\__, | |_|   \__,_|_|\___||___/
--                      __/ |
--                     |___/

-- ---------- rules ----------
hl.window_rule({
    name = "keybinds",
    match = { title = "keybinds" },
    center = true,
    size = "860 900",
    float = true,
})

hl.window_rule({
    name = "rmpc",
    match = { title = "rmpc" },
    float = true,
    size = ar1610,
    center = true,
})

hl.window_rule({
    name = "clock",
    match = { title = "clock" },
    float = true,
    size = "600 220",
    center = true,
})

hl.window_rule({
    name = "kittyfloat",
    match = { title = "kittyfloat" },
    float = true,
    size = ar1610,
    center = true,
})

hl.window_rule({
    name = "superfile",
    match = { title = "superfile" },
    float = true,
    size = ar1610,
    center = true,
})

hl.window_rule({
    name = "nvim",
    match = { title = "nvim" },
    float = true,
    size = ar1610,
    center = true,
})

hl.window_rule({
    name = "launcher",
    match = { title = "launcher" },
    stay_focused = true,
    float = true,
    size = "600 390",
    center = true,
})

hl.window_rule({
    name = "calander",
    match = { title = "calander" },
    float = true,
    size = ar1610,
    center = true,
})

hl.window_rule({
    name = "impala",
    match = { title = "impala" },
    float = true,
    size = "774 1381",
    move = "1776 48",
})

-- ---------- rules ----------

--     _     ______  _____            _                _
--    | |    | ___ \/  __ \          | |              | |
--    | |    | |_/ /| /  \/ __ _  ___| |_   _ __ _   _| | ___  ___
--    | |    |    / | |    / _` |/ _ \ __| | '__| | | | |/ _ \/ __|
--    | |____| |\ \ | \__/\ (_| |  __/ |_  | |  | |_| | |  __/\__ \
--    \_____/\_| \_| \____/\__, |\___|\__| |_|   \__,_|_|\___||___/
--                          __/ |
--                         |___/

-- ---------- rules ----------
hl.window_rule({
    name = "lrcget",
    match = { class = "LRCGET" },
    float = true,
    size = ar1610,
    center = true,
})
-- ---------- rules ----------

--     _____                 ______ _____ ______              _
--    |  _  |                | ___ \  __ \| ___ \            | |
--    | | | |_ __   ___ _ __ | |_/ / |  \/| |_/ /  _ __ _   _| | ___  ___
--    | | | | '_ \ / _ \ '_ \|    /| | __ | ___ \ | '__| | | | |/ _ \/ __|
--    \ \_/ / |_) |  __/ | | | |\ \| |_\ \| |_/ / | |  | |_| | |  __/\__ \
--     \___/| .__/ \___|_| |_\_| \_|\____/\____/  |_|   \__,_|_|\___||___/
--          | |
--          |_|

-- ---------- rules ----------
hl.window_rule({
    name = "openrgb",
    match = { title = "OpenRGB" },
    float = true,
    size = ar1610,
    center = true,
})
-- ---------- rules ----------

--     _____ _                                    _           
--    /  ___| |                                  | |          
--    \ `--.| |_ ___  __ _ _ __ ___    _ __ _   _| | ___  ___ 
--     `--. \ __/ _ \/ _` | '_ ` _ \  | '__| | | | |/ _ \/ __|
--    /\__/ / ||  __/ (_| | | | | | | | |  | |_| | |  __/\__ \
--    \____/ \__\___|\__,_|_| |_| |_| |_|   \__,_|_|\___||___/

-- ---------- rules ----------
hl.window_rule({
	name = "steam-popups",
	match = {
		class = "^steam$",
		title = "negative:^Steam$",
	},
	float = true,
})

hl.window_rule({
	name = "steam-main",
	match = {
		class = "^steam$",
		title = "^Steam$",
	},
	float = false,
})
-- ---------- rules ----------

-- ---------- rules ----------
-- Settings window of the Quickshell config, freely resizable
hl.window_rule({
    name = "quickshell-settings",
    match = { class = "org.quickshell", title = "Settings" },
    float = true,
    center = true,
})

-- Screen of the phone (scrcpy), opened from the bar: keeps the shape of a phone
hl.window_rule({
    name = "phone-mirror",
    match = { title = "Phone mirror" },
    float = true,
    center = true,
})

-- Status bar: slides by itself, so no additional fade or slide from Hyprland
hl.layer_rule({
    name = "quickshell-bar",
    match = { namespace = "quickshell-bar" },
    no_anim = true,
})

-- Launcher, notification center, quick menu and sliders grow out of the frame by
-- themselves. A second animation would tear them off the frame for a moment.
hl.layer_rule({
    name = "quickshell-panels",
    match = { namespace = "quickshell-(launcher|notification-center|quick|brightness)" },
    no_anim = true,
})
-- ---------- rules ----------
