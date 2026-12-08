-- ==========================================
-- HYPRLAND CONFIGURATION
-- ==========================================

-- Core configuration
require("config.programs")
require("config.monitors")
require("config.autostart")
require("config.environment")
require("config.permissions")

-- Appearance
require("config.appearance.general")
require("config.appearance.animations")
require("config.appearance.layouts")

-- Input
require("config.input.keyboard")
require("config.input.devices")

-- Keybindings
require("config.keybindings.applications")
require("config.keybindings.windows")
require("config.keybindings.workspaces")

-- Rules
require("config.rules.windows")
require("config.rules.layers")
