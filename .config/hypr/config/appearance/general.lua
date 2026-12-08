-- ==========================================
-- GENERAL LOOK AND FEEL
-- ==========================================

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 20,

		border_size = 2,

		col = {
			active_border = {
				colors = { "rgba(cba6f7ee)", "rgba(89b4faee)" },
				angle = 45,
			},
			inactive_border = "rgba(45475aaa)",
		},

		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		active_opacity = 0.75,
		inactive_opacity = 0.75,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 8,
			passes = 3,
			vibrancy = 0.17,
			noise = 0.0117,
		},
	},

	animations = {
		enabled = true,
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = false,
	},

	layers = {
		allow_new_top_layers_over_existing_fullscreen = true,
	},
})
