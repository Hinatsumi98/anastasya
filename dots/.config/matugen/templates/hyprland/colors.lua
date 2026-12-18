hl.config({
    general = {
        col = {
            active_border   = "rgba({{colors.primary.default.hex_stripped}}cc) rgba({{colors.tertiary.default.hex_stripped}}aa) 45deg",
            inactive_border = "rgba({{colors.surface_container_low.default.hex_stripped}}55)",
        },
    },
    misc = {
        background_color = "rgba({{colors.surface.dark.hex_stripped}}FF)",
    },
})

hl.window_rule({
    match        = { pin = 1 },
    border_color = "rgba({{colors.error.default.hex_stripped}}cc) rgba({{colors.primary.default.hex_stripped}}aa) 45deg",
})
