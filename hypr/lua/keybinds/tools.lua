--     _____                              _           _
--    /  ___|                            | |         | |
--    \ `--.  ___ _ __ ___  ___ _ __  ___| |__   ___ | |_ ___
--     `--. \/ __| '__/ _ \/ _ \ '_ \/ __| '_ \ / _ \| __/ __|
--    /\__/ / (__| | |  __/  __/ | | \__ \ | | | (_) | |_\__ \
--    \____/ \___|_|  \___|\___|_| |_|___/_| |_|\___/ \__|___/

-- ---------- Game Mode ----------
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.exec_cmd("~/.config/hypr/scripts/gamemode.sh"), { desc = "toggle game mode" })
-- ---------- Game Mode ----------

-- ---------- Screenshots ----------
-- Screenshot of a selected region
-- hl.bind(
-- 	mainMod .. " + SHIFT + S",
-- 	hl.dsp.exec_cmd('bash -c \'grim -g "$(slurp)" /home/chris/Pictures/screenshots/$(date +"%Y-%m-%d_%H-%M-%S").png\''),
-- 	{ desc = "take a screenshot of a region" }
-- )
--
-- Screenshots of all screens
-- hl.bind(
-- 	mainMod .. " + CTRL + S",
-- 	hl.dsp.exec_cmd('grim /home/chris/Pictures/screenshots/$(date +"%Y-%m-%d_%H-%M-%S").png'),
-- 	{ desc = "take a fullscreen screenshot" }
-- )

-- HyprCapture: Screenshot-Auswahl (Region)
hl.bind("SUPER + SHIFT + s", hl.plugin.hyprcapture.open)

-- HyprCapture: Screenshot mit Editor
hl.bind("SUPER + CTRL + s", hl.plugin.hyprcapture.open_editor)
-- ---------- Screenshots ----------

--      _   _       _   _  __
--     | \ | | ___ | |_(_)/ _|_   _
--     |  \| |/ _ \| __| | |_| | | |
--     | |\  | (_) | |_| |  _| |_| |
--     |_| \_|\___/ \__|_|_|  \__,_|

-- ---------- Notifications ----------
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("qs ipc call notifications toggleCenter"), { desc = "toggle notification center" })
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("~/.config/hypr/scripts/dnd.sh"), { desc = "toggle do not disturb" })
-- ---------- Notifications ----------
