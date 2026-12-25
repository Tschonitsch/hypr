--      ___        _            _             _
--     / _ \      | |          | |           | |
--    / /_\ \_   _| |_ ___  ___| |_ __ _ _ __| |_
--    |  _  | | | | __/ _ \/ __| __/ _` | '__| __|
--    | | | | |_| | || (_) \__ \ || (_| | |  | |_
--    \_| |_/\__,_|\__\___/|___/\__\__,_|_|   \__|

-- ---------- Autostart ----------
hl.on("hyprland.start", function()
	-- Enabled
	hl.exec_cmd("hyprpm reload -n") -- Load Hyprland Plugins (hyprcapture)
	hl.exec_cmd("hyprpolkitagent") -- Polkitagent (sudo for GUIs)
	-- hl.exec_cmd("waybar") -- statusbar, replaced by the quickshell bar
	hl.exec_cmd("openrgb -p pcoff") -- Starts a openrgb profile
	hl.exec_cmd("quickshell") -- Notification daemon and wallpaper switcher
	hl.exec_cmd("awww-daemon") -- Wallpaper (awww img ...)
	hl.exec_cmd("calcurse --daemon") -- Reminders for appointments

	-- Disabled
	-- hl.exec_cmd("~/.config/waybar/scripts/launch.sh") -- Waybar start script bc 2 monitors
	-- hl.exec_cmd("mpvpaper -o \"--loop --video-aspect-override=no --panscan=1.0\" DP-1 /home/chris/Videos/wallpaper/Terrarium.mp4")
	-- hl.exec_cmd("mpvpaper -o \"--loop --video-aspect-override=no --panscan=1.0\" DP-2 /home/chris/Videos/wallpaper/Terrarium.mp4")
end)
-- ---------- Autostart ----------
