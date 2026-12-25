--     _____                  _
--    |_   _|                | |
--      | | _ __  _ __  _   _| |_
--      | || '_ \| '_ \| | | | __|
--     _| || | | | |_) | |_| | |_
--     \___/_| |_| .__/ \__,_|\__|
--               | |
--               |_|

-- ---------- Input ----------
hl.config({
	input = {
		kb_model = [[Empty]],
		kb_layout = "de", -- Keyboard Language
		numlock_by_default = false,
		resolve_binds_by_sym = false,
		repeat_rate = 25,
		repeat_delay = 600,

		-- Mouse
		follow_mouse = 1, -- Focus follows mouse
		sensitivity = 0, -- -1.0 to 1.0
		force_no_accel = false,
		rotation = 0, -- Rotation clockwise 0 to 259
		left_handed = false, -- switches RMB and LMB
		-- Mouse

		-- Touchpad
		touchpad = {
			disable_while_typing = false,
			natural_scroll = false,
		},
		-- Touchpad

		-- Touchdevice
		touchdevice = {
			enabled = true,
			transform = 0,
			output = [[Auto]],
		},
		-- Touchdevice

		-- Tablet
		tablet = {
			transform = 0,
			output = [[Empty]],
			region_postition = { 0, 0 },
			absolute_region_position = false,
			region_size = { 1, 1 },
			relative_input = false,
			left_handed = false,
			active_area_size = { 0, 0 },
			active_area_position = { 0, 0 },
		},
		-- Tablet

		-- Tablettool
		tablettool = {
			eraser_button_mode = 0,
			eraser_button_override = 0,
			pressure_range_min = -1.0,
			pressure_range_max = -1.0,
		},
		-- Tablettool
	},
})
-- ---------- Input ---------
