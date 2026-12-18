-- Anastasya (The Tsaritsa / Snezhnaya Cryo) Theme
hl.config({
    general = {
        col = {
            active_border   = { colors = { "rgba(9bd4ffcc)", "rgba(c19ae0aa)" }, angle = 45 },
            inactive_border = "rgba(25324d55)",
        },
    },
    misc = {
        background_color = "rgba(0b0f19FF)",
    },
})

hl.window_rule({
    match        = { pin = true },
    border_color = { colors = { "rgba(ff8a9ecc)", "rgba(9bd4ffaa)" }, angle = 45 },
})
