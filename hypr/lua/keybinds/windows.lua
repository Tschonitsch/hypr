--     _    _ _           _               
--    | |  | (_)         | |              
--    | |  | |_ _ __   __| | _____      __
--    | |/\| | | '_ \ / _` |/ _ \ \ /\ / /
--    \  /\  / | | | | (_| | (_) \ V  V / 
--     \/  \/|_|_| |_|\__,_|\___/ \_/\_/  
                                      
-- ---------- Config ----------
-- Window Keybinds
hl.bind(mainMod .. " + C", hl.dsp.window.close(), { desc = "close focused window" })
hl.bind(mainMod .. " + B", hl.dsp.window.float({ action = "toggle" }), { desc = "toggle floating window" })
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(0), { desc = "toggle fullscreen" })
hl.bind(mainMod .. " + V", hl.dsp.layout("togglesplit"), { desc = "toggle split layout" })

-- Snapwindow (swap)
hl.bind(mainMod .. " + " .. thirdMod .. " + H", hl.dsp.window.swap({ direction = "left" }), { desc = "swap window left" })
hl.bind(mainMod .. " + " .. thirdMod .. " + L", hl.dsp.window.swap({ direction = "right" }), { desc = "swap window right" })
hl.bind(mainMod .. " + " .. thirdMod .. " + K", hl.dsp.window.swap({ direction = "up" }), { desc = "swap window up" })
hl.bind(mainMod .. " + " .. thirdMod .. " + J", hl.dsp.window.swap({ direction = "down" }), { desc = "swap window down" })

-- Move window
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }), { desc = "move window left" })
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }), { desc = "move window right" })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }), { desc = "move window up" })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }), { desc = "move window down" })
-- ---------- Config ----------

--    ______
--    |  ___|
--    | |_ ___   ___ _   _ ___
--    |  _/ _ \ / __| | | / __|
--    | || (_) | (__| |_| \__ \
--    \_| \___/ \___|\__,_|___/

-- Move focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { desc = "focus window to the left" })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }), { desc = "focus window to the right" })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }), { desc = "focus window above" })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }), { desc = "focus window below" })

--    ______          _
--    | ___ \        (_)
--    | |_/ /___  ___ _ _______
--    |    // _ \/ __| |_  / _ \
--    | |\ \  __/\__ \ |/ /  __/
--    \_| \_\___||___/_/___\___|

-- ---------- Resize ----------
-- Resize window
hl.bind("CTRL + SHIFT + H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { desc = "resize window left" })
hl.bind("CTRL + SHIFT + L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { desc = "resize window right" })
hl.bind("CTRL + SHIFT + K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { desc = "resize window up" })
hl.bind("CTRL + SHIFT + J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { desc = "resize window down" })

-- Precise resize window
hl.bind(mainMod .. " + CTRL + SHIFT + H", hl.dsp.window.resize({ x = -4, y = 0, relative = true }), { desc = "precisely resize window left" })
hl.bind(mainMod .. " + CTRL + SHIFT + L", hl.dsp.window.resize({ x = 4, y = 0, relative = true }), { desc = "precisely resize window right" })
hl.bind(mainMod .. " + CTRL + SHIFT + K", hl.dsp.window.resize({ x = 0, y = -4, relative = true }), { desc = "precisely resize window up" })
hl.bind(mainMod .. " + CTRL + SHIFT + J", hl.dsp.window.resize({ x = 0, y = 4, relative = true }), { desc = "precisely resize window down" })

-- Mouse move/resize window
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, desc = "drag window with mouse" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, desc = "resize window with mouse" })
-- ---------- Resize ----------
