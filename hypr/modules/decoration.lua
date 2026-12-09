hl.config({
    general = {
        gaps_in  = 0,
        gaps_out = 4,
        border_size = 2,
        col = {
            active_border   = "rgba(595959cc)",
            inactive_border = "rgba(59595900)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding         = 14,
        rounding_power   = 6,
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled        = false,
            range          = 4,
            render_power   = 3,
            color          = 0xee3c3836,
            color_inactive = 0xee1a1a1a,
        },
        blur = {
            enabled   = true,
            size      = 2,
            passes    = 3,
            vibrancy  = 0.1696,
        },
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
        force_split = 2, -- 0 -> за мышкой, 1 -> всегда слева/сверху, 2 -> всегда справа/снизу
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})
