-- Hyprland 0.57.1 Lua configuration.
-- Keep modules alongside this file; require searches the config directory.
require("hypr-env")
local colors = require("hypr-colors")
require("hypr-kb")
require("hypr-exec")
require("hypr-wr")
-- require("hypr-touch") -- previously disabled

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.config({
    general = {
        allow_tearing = false,
        gaps_in = 4,
        gaps_out = 26,
        border_size = 1,
        col = {
            active_border = { colors = { colors.border1, colors.border2 }, angle = colors.border_angle },
            inactive_border = colors.border_inactive,
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 8,
        blur = {
            enabled = true,
            xray = false,
            special = false,
            new_optimizations = true,
            ignore_opacity = true,
            size = 4,
            passes = 1,
            brightness = 0.6,
            noise = 0.02,
            contrast = 1.2,
        },
        dim_inactive = false,
        dim_strength = 0.5,
        dim_special = 0,
    },
    animations = { enabled = true },
    dwindle = { preserve_split = true, smart_split = false, smart_resizing = false },
    cursor = { no_hardware_cursors = 1 }, -- replaces the obsolete WLR environment variable
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        vrr = 0,
        mouse_move_enables_dpms = false,
        key_press_enables_dpms = true,
    },
})
hl.curve("linear", { type = "bezier", points = { {0, 0}, {1, 1} } })
hl.curve("md3_standard", { type = "bezier", points = { {0.2, 0}, {0, 1} } })
hl.curve("md3_decel", { type = "bezier", points = { {0.05, 0.7}, {0.1, 1} } })
hl.curve("md3_accel", { type = "bezier", points = { {0.3, 0}, {0.8, 0.15} } })
hl.curve("overshot", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.1} } })
hl.curve("crazyshot", { type = "bezier", points = { {0.1, 1.5}, {0.76, 0.92} } })
hl.curve("hyprnostretch", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.0} } })
hl.curve("fluent_decel", { type = "bezier", points = { {0.1, 1}, {0, 1} } })
hl.curve("easeInOutCirc", { type = "bezier", points = { {0.85, 0}, {0.15, 1} } })
hl.curve("easeOutCirc", { type = "bezier", points = { {0, 0.55}, {0.45, 1} } })
hl.curve("easeOutExpo", { type = "bezier", points = { {0.16, 1}, {0.3, 1} } })
hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "md3_decel", style = "popin 60%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 2.5, bezier = "md3_decel" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.5, bezier = "easeOutExpo", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "md3_decel", style = "slidevert" })
