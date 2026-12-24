---@module 'hl'
-- window rules
-- Ignore client maximize requests so windows always tile
-- (e.g. kitty remembers a "maximized" state and requests it on every launch)
hl.window_rule({
  name = "suppress-maximize-events",
  suppress_event = "maximize",
  match = {
    class = ".*",
  },
})

hl.window_rule({
  name = "dolphin-float",
  float = true,
  match = {
    title = "Dolphin$",
  },
})

hl.window_rule({
  name = "thunar-float",
  rounding = 10,
  float = true,
  size = {900, 600},
  move = {"(monitor_w)*0.25", "(monitor_h)*0.25"},
  match = {
    initial_class = "thunar",
  },
})

hl.window_rule({
  name = "show-me-the-key",
  rounding = 0,
  match = {
    class = ".*showmethekey",
    title = "^(Show Me The Key)$",
  },
})

hl.window_rule({
  name = "spotify",
  rounding = 10,
})

hl.window_rule({
  name = "rgraphics_device",
  rounding = 10,
  match = {
    initial_class = "^(R_x11)$",
  },
})

hl.window_rule({
  name = "nm_connection_editor",
  rounding = 10,
  float = true,
  size = {900, 600},
  move = {"((monitor_w * 0.5) - (window_w * 0.5))", "((monitor_h * 0.5) - (window_h * 0.35))"},
  match = {
    initial_class = "nm-connection-editor",
  },
})

hl.window_rule({
  name = "airctl",
  rounding = 15,
  float = true,
  move = {"((monitor_w * 0.5) - (window_w * 0.5))", "((monitor_h * 0.5) - (window_h * 0.35))"},
  match = {
    title = "AIRCTL",
  },
})

hl.window_rule({
  name = "zircon",
  rounding = 10,
  animation = "slide",
  match = {
    initial_class = "io.github.zircon.RPlot",
  },
})


-- layer rules
hl.layer_rule({
  name = "quickshell-sidebar",
  blur = true,
  xray = true,
  animation = "slide right",
  ignore_alpha = 0.1,
  match = {
    namespace = "quickshell",
  },
})

hl.layer_rule({
  name = "sidebar-logic",
  blur = true,
  xray = true,
  animation = "slide right",
  ignore_alpha = 0.1,
  match = {
    namespace = "quickshell-sidebar",
  },
})

hl.layer_rule({
  name = "topbar",
  animation = "slide",
  match = {
    namespace = "quickshell-topbar",
  },
})

hl.layer_rule({
  name = "keybinds-glass",
  blur = true,
  xray = true,
  animation = "slide",
  ignore_alpha = 0.5,
  match = {
    namespace = "quickshell-keybinds",
  },
})

-- the deck animates itself in QML
hl.layer_rule({
  name = "notifications",
  no_anim = true,
  match = {
    namespace = "quickshell-notifications",
  },
})

-- configure the grouped window rules and colors
hl.config({
  group = {
    auto_group = true,
    groupbar = {
      enabled = true,
      render_titles = false,
    },
  },
})
