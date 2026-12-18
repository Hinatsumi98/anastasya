-- Snezhnaya Midnight (Anastasya) — Hyprland 0.57+ Lua config

-- Monitor (adjust DP-1 to match `hyprctl monitors`)
hl.monitor({
    output = "DP-1",
    mode = "2560x1440@165",
    position = "0x0",
    scale = 1,
})

-- Autostart
hl.exec_cmd("hyprpaper")
hl.exec_cmd("quickshell -c anastasya")

-- Environment
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- Core options
hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 12,
        border_size = 2,
        col = {
            active_border = "rgba(7dd3fcee)",
          inactive_border = "rgba(24344daa)",
        },
        layout = "dwindle",
        allow_tearing = false,
    },

    decoration = {
        rounding = 12,
        active_opacity = 0.96,
        inactive_opacity = 0.88,

        shadow = {
            enabled = true,
            range = 18,
            render_power = 3,
            color = "rgba(050810cc)",
        },

        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
            noise = 0.015,
            contrast = 0.95,
            brightness = 0.85,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,
    },
})

-- Animations
hl.curve("frost", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
hl.animation({ leaf = "windows",    enabled = true, speed = 5, bezier = "frost",   style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",     enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade",       enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "frost",   style = "slidevert" })

-- Keybinds
local mainMod = "SUPER"

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("konsole"))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd("kate"))
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + M",      hl.dsp.exec_cmd("spotify"))
hl.bind(mainMod .. " + L",      hl.dsp.exec_cmd("hyprlock"))

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
-- hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen()) -- uncomment to test fullscreen name

-- Focus
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces 1–5
for i = 1, 5 do
    hl.bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
    end

    -- Mouse binds (drag/resize windows with SUPER + Left/Right click)
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    -- Window rules for translucent moodiness
    hl.window_rule({
        match = { class = "^(org.kde.konsole)$" },
                   opacity = "0.92 0.85",
    })
    hl.window_rule({
        match = { class = "^(org.kde.kate)$" },
                   opacity = "0.95 0.88",
    })
    hl.window_rule({
        match = { class = "^(Spotify)$" },
                   opacity = "0.95 0.88",
    })
