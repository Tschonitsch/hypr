--      ___                  
--     / _ \                 
--    / /_\ \_ __  _ __  ___ 
--    |  _  | '_ \| '_ \/ __|
--    | | | | |_) | |_) \__ \
--    \_| |_/ .__/| .__/|___/
--          | |   | |        
--          |_|   |_|        

-- ---------- Terminal (TUI, CLI) ----------
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal), { desc = "launches the terminal" })
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(note), { desc = "launches the notes app" })
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal .. " --title kittyfloat"), { desc = "launches floating kitty terminal" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(terminal .. ' --title superfile zsh -ic "spf; exec zsh"'), { desc = "launches superfile file manager" })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(terminal .. " --title rmpc rmpc"), { desc = "launches rmpc music client" })
-- hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(terminal .. " --title launcher bash ~/.config/hypr/scripts/fzfLauncher.sh"), {desc = "launches the launcher"})
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("qs ipc call launcher toggle"), { desc = "toggles the quickshell launcher" })
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("qs ipc call settings page Keybinds"), { desc = "opens the quickshell keybind page" })
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("qs ipc call wallpaper toggle"), { desc = "wallpaper switcher" })
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("qs ipc call quick toggle"), { desc = "toggles the quick settings" })
-- ---------- Terminal (TUI, CLI) ----------

-- ---------- GUI ----------
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(browser), { desc = "launches the browser" })
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(editor), { desc = "launches the editor" })
-- ---------- GUI ----------

-- ---------- Waybar toggle ----------
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("qs ipc call bar toggle"), { desc = "toggle the status bar" })
-- ---------- Waybar toggle ----------
