hl.window_rule({
    match = { class = "(kitty|com.mitchellh.ghostty)" },
    tag = "+terminal",
})
hl.window_rule({ match = { tag = "terminal" }, tag = "-default-opacity" })
hl.window_rule({ match = { tag = "terminal" }, opacity = "0.97 0.9" })
