local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule


hl.window_rule({
    name = "no-border-single-window",
    match = {
        float = false,
        workspace = "w[tv1]",
    },
    border_size = 0,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})


hl.window_rule({
    name   = "obs-scripts-float",
    match  = { 
      class = "com.obsproject.Studio",
      title = "Скрипты"},
    float  = true,
    center = true,
    size   = "400 540"
})


hl.window_rule({
    name   = "galculator-float",
    match  = { class = "galculator" },
    float  = true,
    center = true,
    size   = "400 540"
})

-- Nautilus
hl.window_rule({
    name   = "nautilus-float",
    match  = { class = "org.gnome.Nautilus" },
    float  = true,
    center = true,
    size   = "1100 700"
})

-- swayimg
hl.window_rule({
    name   = "swayimg-float",
    match  = { class = "swayimg" },
    float  = true,
    center = true
})

hl.window_rule({
    match = { title = "Open File" },
    size   = "1100 700"
})

hl.window_rule({
    match = { title = "Select Folder" },
    float  = true,
    center = true,
    size   = "1100 700"
})

hl.window_rule({
    name   = "virt-manager-float",
    match  = { class = "virt-manager" },
    float  = true,
    center = true,
    size   = "900 500"
})

hl.window_rule({
    name   = "mpv-float",
    match  = { class = "mpv" },
    float  = true,
    center = true
})

hl.layer_rule({
    name = "swaync-control-center",
    match = { namespace = "swaync-control-center" },
    blur = true,
    ignore_alpha = 0.5,
    animation = "slide right",
})

hl.layer_rule({
    name = "swaync-notification-window",
    match = { namespace = "swaync-notification-window" },
    blur = true,
    ignore_alpha = 0.5,
})

hl.layer_rule({
    name = "launcher",
    match = { namespace = "launcher" },
    blur = true,
    ignore_alpha = 0.5,
    animation = "slide",
})

hl.layer_rule({
    name = "logout-dialog",
    match = { namespace = "logout_dialog" },
    blur = true,
    ignore_alpha = 0.5,
    animation = "slide",
})
