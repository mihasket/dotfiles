-- ==========================================
-- WINDOW RULES
-- ==========================================

-- Ignore maximize requests from all applications
local suppressMaximizeRule = hl.window_rule({
	name = "suppress-maximize-events",
	match = {
		class = ".*",
	},
	suppress_event = "maximize",
})

-- Fix XWayland dragging issues
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Hyprland-run window
hl.window_rule({
	name = "move-hyprland-run",
	match = {
		class = "hyprland-run",
	},
	move = "20 monitor_h-120",
	float = true,
})

-- Satty screenshot window
hl.window_rule({
	name = "satty-floating",
	match = {
		class = "^com\\.gabm\\.satty$",
	},
	float = true,
	center = true,
	opacity = "0.95 override 0.95 override",
})

hl.window_rule({
	name = "spotify-opacity",
	match = {
		class = "Spotify",
	},
	opacity = "0.75 override 0.70 override",
})

hl.window_rule({
	name = "helium-browser-opacity",
	match = {
		class = "helium-browser",
	},
	opacity = "0.95 override 0.90 override",
})

hl.window_rule({
	match = {
		class = "^com\\.mitchellh\\.ghostty$",
	},
	opacity = "1 1",
})
