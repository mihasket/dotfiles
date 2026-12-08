-- ==========================================
-- WINDOW KEYBINDINGS
-- ==========================================

-- Close active window
local closeWindowBind = hl.bind(MainMod .. " + Q", hl.dsp.window.close())

-- Toggle floating
hl.bind(MainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))

-- Pseudo tiling
hl.bind(MainMod .. " + G", hl.dsp.window.pseudo())

-- Toggle split (dwindle only)
hl.bind(MainMod .. " + J", hl.dsp.layout("togglesplit"))

-- Change focus
hl.bind(MainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(MainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(MainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(MainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Move and resize windows with mouse
hl.bind(MainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(MainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Fullscreen
hl.bind("SHIFT + F11", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
