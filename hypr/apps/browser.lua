-- Browser types.
hl.window_rule({
    match = { class = "[cC]hromium" },
    tag = "+chromium-based-browser",
    -- Keep fullscreen video from switching the display into HDR.
    no_auto_hdr = true,
})
hl.window_rule({
    match = { class = "[fF]irefox" },
    tag = "+firefox-based-browser",
})
hl.window_rule({ match = { tag = "chromium-based-browser" }, tag = "-default-opacity" })
hl.window_rule({ match = { tag = "firefox-based-browser" }, tag = "-default-opacity" })

-- Force Chromium-based browsers into a tile to deal with --app behavior.
hl.window_rule({ match = { tag = "chromium-based-browser" }, float = false })

hl.window_rule({ match = { tag = "chromium-based-browser" }, opacity = "1.0 0.97" })
hl.window_rule({ match = { tag = "firefox-based-browser" }, opacity = "1.0 0.97" })
