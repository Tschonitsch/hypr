--    ___  ___            _ _                 
--    |  \/  |           (_) |                
--    | .  . | ___  _ __  _| |_ ___  _ __ ___ 
--    | |\/| |/ _ \| '_ \| | __/ _ \| '__/ __|
--    | |  | | (_) | | | | | || (_) | |  \__ \
--    \_|  |_/\___/|_| |_|_|\__\___/|_|  |___/

-- ---------- Monitors ---------- 
hl.monitor({
	output = "DP-1",
	mode = "2560x1440@320",
	position = "0x5",
	scale = 1,
    bitdepth = 8,
    cm = "srgb",
})

hl.monitor({
	output = "DP-2",
	mode = "2560x1440@165",
	position = "-1440x140",
	scale = 1,
	transform = 3,
})

-- hl.monitor({
--     output   = "HDMI-A-1",
--     mode     = "3840x2160@60",
--     position = "0x0",
--     scale    = 2,
-- })

-- Main Monitor
hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-1", persistent = true })

-- Left Monitor
hl.workspace_rule({ workspace = "6", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "7", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "8", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "9", monitor = "DP-2", persistent = true })
hl.workspace_rule({ workspace = "10", monitor = "DP-2", persistent = true })

-- ---------- Monitors ---------- 
