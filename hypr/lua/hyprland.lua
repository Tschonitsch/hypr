--     _   _                  _                 _
--    | | | |                | |               | |
--    | |_| |_   _ _ __  _ __| | __ _ _ __   __| |
--    |  _  | | | | '_ \| '__| |/ _` | '_ \ / _` |
--    | | | | |_| | |_) | |  | | (_| | | | | (_| |
--    \_| |_/\__, | .__/|_|  |_|\__,_|_| |_|\__,_|
--            __/ | |
--           |___/|_|

-- ---------- Farben ----------
require("colors")
-- ---------- Farben ----------

-- ---------- System ----------
require("system.env")
require("system.misc")
require("system.render")
require("system.permissions")
require("system.plugins")
require("system.autostart")
-- ---------- System ----------

-- ---------- Hardware ----------
require("monitors")
require("hardware.input")
require("hardware.gestures")
-- ---------- Hardware ----------

-- ---------- Decoration ----------
-- Game mode: scripts/gamemode.sh creates or removes this flag file
local gameFlag = io.open((os.getenv("XDG_RUNTIME_DIR") or "/tmp") .. "/hypr-gamemode")
if gameFlag then
    gameFlag:close()
    require("decoration.decoration_game")
    require("decoration.animations_game")
else
    require("decoration.decoration")
    require("decoration.animations")
end
require("decoration.layers")
require("decoration.group")
require("decoration.layouts")
-- ---------- Decoration ----------

-- ---------- Rules ----------
require("rules.rules")
-- ---------- Rules ----------

-- ---------- Keybinds ----------
require("keybinds.keybinds")
-- ---------- Keybinds ----------
