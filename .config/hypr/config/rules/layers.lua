-- ==========================================
-- LAYER RULES
-- ==========================================

-- Example:
-- local overlayLayerRule = hl.layer_rule({
--     name = "no-anim-overlay",
--     match = {
--         namespace = "^my-overlay$",
--     },
--     no_anim = true,
-- })

-- overlayLayerRule:set_enabled(false)

hl.layer_rule({
	match = { namespace = "waybar" },
	blur = true,
	ignore_alpha = 0.1,
})

hl.layer_rule({
	match = { namespace = "rofi" },
	dim_around = true,
})
