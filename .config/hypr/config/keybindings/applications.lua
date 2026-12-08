-- ==========================================
-- APPLICATION KEYBINDINGS
-- ==========================================
local volume = "bash ~/.config/hypr/scripts/volume.sh "

hl.bind(MainMod .. " + T", hl.dsp.exec_cmd(Terminal))
hl.bind(MainMod .. " + E", hl.dsp.exec_cmd(FileManager))
hl.bind(MainMod .. " + B", hl.dsp.exec_cmd(Browser))
hl.bind(MainMod .. " + R", hl.dsp.exec_cmd(Menu))
hl.bind(MainMod .. " + D", hl.dsp.exec_cmd(Discord))

-- Powermenu
hl.bind("CTRL + ALT + DELETE", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/powermenu.sh"))

-- Change wallpaper
hl.bind(MainMod .. " + W", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/wallpaper.sh"))

-- ==========================================
-- SCREENSHOT KEYBINDINGS
-- ==========================================

-- Select region and open Satty
hl.bind(
	MainMod .. " + P",
	hl.dsp.exec_cmd("sh -c 'geometry=$(slurp) || exit 1; grim -g \"$geometry\" - | satty --filename -'"),
	{
		description = "Screenshot: Select region",
	}
)

-- Entire screen
hl.bind("Print", hl.dsp.exec_cmd("grim - | satty --filename -"), {
	description = "Screenshot: Full screen",
})

-- Audio controls with Dunst notifications
hl.bind("F9", hl.dsp.exec_cmd(volume .. "mute"), { locked = true })
hl.bind("F10", hl.dsp.exec_cmd(volume .. "down"), { locked = true, repeating = true })
hl.bind("F11", hl.dsp.exec_cmd(volume .. "up"), { locked = true, repeating = true })
