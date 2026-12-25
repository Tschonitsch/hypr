-- ---------- Rounding ----------
-- Radius of the windows, from the corner setting of Quickshell (settings,
-- Appearance page). It matches the screen frame, see frameRadius in Theme.qml.
-- Quickshell applies changes at once, this is for every (re)load of Hyprland.

local levels = { square = 0, small = 6, medium = 12, round = 20 }

local base = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
local file = io.open(base .. "/quickshell/config.json")
local level
if file then
	level = file:read("a"):match('"corners"%s*:%s*"(%a+)"')
	file:close()
end

-- Unknown or missing: round, like in Quickshell
return levels[level] or levels.round
-- ---------- Rounding ----------
