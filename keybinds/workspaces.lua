--     _    _            _                                  
--    | |  | |          | |                                 
--    | |  | | ___  _ __| | _____ _ __   __ _  ___ ___  ___ 
--    | |/\| |/ _ \| '__| |/ / __| '_ \ / _` |/ __/ _ \/ __|
--    \  /\  / (_) | |  |   <\__ \ |_) | (_| | (_|  __/\__ \
--     \/  \/ \___/|_|  |_|\_\___/ .__/ \__,_|\___\___||___/
--                               | |                        
--                               |_|                        

-- Scroll workspaces
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.focus({ workspace = "m+1" }), { desc = "switch to next workspace" })
hl.bind(mainMod .. " + CONTROL + H", hl.dsp.focus({ workspace = "m-1" }), { desc = "switch to previous workspace" })

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "m+1" }), { desc = "switch to next workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "m-1" }), { desc = "switch to previous workspace" })

-- Switch workspace
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = tostring(i) }), { desc = "switch to workspace " .. i })
end

-- Move window to workspace
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = tostring(i) }), { desc = "move window to workspace " .. i })
end
