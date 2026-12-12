-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/

-- Local shared defaults. Each module has its own error scope, so one broken
-- optional app rule does not prevent the rest of the configuration loading.
require("envs")
require("base-windows")

require("monitors")
require("input")
require("bindings")
require("looknfeel")
require("autostart")
require("tiling")

-- Apply the CachyOS defaults before local app rules so local choices win.
require("cachyos-windows")

-- Keep this list explicit: Lua's require() does not expand globs.
require("apps.browser")
require("apps.discord")
require("apps.hyprshot")
require("apps.pip")
require("apps.qemu")
require("apps.rvu")
require("apps.signal")
require("apps.steam")
require("apps.system")
require("apps.terminals")
require("apps.voxel-automation")
require("apps.walker")

hl.config({
    cursor = {
        no_hardware_cursors = true,
    },
})

-- For Noctalia Color templates
require("noctalia").apply_theme()
