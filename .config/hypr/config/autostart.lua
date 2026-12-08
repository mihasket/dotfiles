-- ==========================================
-- AUTOSTART
-- ==========================================

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprsunset & hyprpaper & hypridle")
	hl.exec_cmd("wl-clip-persist --clipboard regular")
end)
