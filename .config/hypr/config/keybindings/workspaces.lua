-- ==========================================
-- WORKSPACE KEYBINDINGS
-- ==========================================

-- Switch workspaces with SUPER + [0-9]
-- Move windows with SUPER + SHIFT + [0-9]

for i = 1, 10 do
	local key = i % 10

	hl.bind(MainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))

	hl.bind(MainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(MainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

hl.bind(MainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces
hl.bind(MainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(MainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
