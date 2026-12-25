--    ______                         _   _
--    |  _  \                       | | (_)
--    | | | |___  ___ ___  _ __ __ _| |_ _  ___  _ __
--    | | | / _ \/ __/ _ \| '__/ _` | __| |/ _ \| '_ \
--    | |/ /  __/ (_| (_) | | | (_| | |_| | (_) | | | |
--    |___/ \___|\___\___/|_|  \__,_|\__|_|\___/|_| |_|

-- ---------- Cursor / Theme ----------
hl.env("GTK_THEME", "Adwaita-dark")
hl.env("XCURSOR_THEME", "Kitty")
hl.env("HYPRCURSOR_THEME", "Kitty")
hl.env("XCURSOR_SIZE", "30")
hl.env("HYPRCURSOR_SIZE", "30")
-- ---------- Cursor / Theme ----------

-- ---------- Config ----------
hl.config({

	-- ---------- Decoration ----------
	decoration = {
		rounding = require("decoration.rounding"), -- setting of Quickshell
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		fullscreen_opacity = 1.0,
		dim_modal = false,
		dim_inactive = false,
		dim_strength = 0.1,
		dim_special = 0.2,
		dim_around = 0.4,
		border_part_of_window = false,

		-- Blur --
		blur = {
			enabled = false,
			size = 2,
			--variant = "kawase", -- kawase, frost, ripple, drops, water, fluid_jar, prism, heat_shimmer, acrylic, aurora, haze.
			passes = 3,
			ignore_opacity = false,
			new_optimizations = false,
			xray = false,
			noise = 0.01,
			contrast = 1.0,
			brightness = 1.0,
			vibrancy = 0.0,
			vibrancy_darkness = 0.0,
			special = false,
			popups = false,
			popups_ignorealpha = 0.2,
			input_methods = false,
			input_methods_ignorealpha = 0.2,
		},
		-- Blur --

		-- Shadow --
		shadow = {
			enabled = false,
			range = 4,
			render_power = 3,
			sharp = false,
			color = on_primary,
			color_inactive = surface_dim,
			offset = "0, 0",
			scale = 1.0,
		},
		-- Shadow --

		-- Glow --
		glow = {
			enabled = false,
			range = 20,
			render_power = 4, -- max 4
			color = on_primary,
			color_inactive = on_primary,
		},
		-- Glow --

		-- Motion blur
		motion_blur = {
			enabled = false,
			samples = 7,
		},
		-- Motion blur

		-- Wobble
		wobble = {
			enabled = false,
			mesh = 2,
			stiffness = 100,
			damping = 20,
			mass = 100,
			intensity = 1.0,
			value_epsilon = 0.25,
			velocity_epsilon = 2,
		},
		-- Wobble
	},
	-- ---------- Decoration ----------

	-- ---------- General ----------
	general = {
		border_size = 1,
		gaps_in = 4,
		gaps_out = 10,
		float_gaps = 10,
		gaps_workspaces = 0,

		col = {
			-- Same colors as in Quickshell: accent and the line around its menus
			active_border = primary,
			inactive_border = outline_variant,
			nogroup_border_active = primary,
			nogroup_border = "rgba(00000000)",
		},

		layout = "dwindle", -- dwindle, scrolling, master, monocle
		no_focus_fallback = false,
		resize_on_border = false,
		extend_border_grab_area = 0,
		hover_icon_on_border = false,
		allow_tearing = false,
		resize_corner = 0,
		modal_parent_blocking = false,

		-- Snap --
		snap = {
			enabled = false,
			window_gap = 10,
			monitor_gap = 10,
			border_overlap = false,
			respect_gaps = false,
		},
		-- Snap --
	},
	-- ---------- General ----------
})
-- ---------- Config ----------
