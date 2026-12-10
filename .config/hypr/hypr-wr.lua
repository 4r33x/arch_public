hl.window_rule({ name = "window-2", match = { class = "^(Brave-browser)$" }, opacity = "0.90 0.90" })
hl.window_rule({ name = "window-3", match = { class = "^(Steam)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-4", match = { class = "^(steam)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-5", match = { class = "^(steamwebhelper)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-6", match = { class = "^(Spotify)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-7", match = { class = "^(Code)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-8", match = { class = "^(thunar)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-9", match = { class = "^(file-roller)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-10", match = { class = "^(nwg-look)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-11", match = { class = "^(qt5ct)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-12", match = { class = "^(vesktop)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-13", match = { class = "^(hyprland-share-picker)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-14", match = { class = "^(pavucontrol)$" }, opacity = "0.80 0.70", float = true })
hl.window_rule({ name = "window-15", match = { class = "^(org.kde.polkit-kde-authentication-agent-1)$" }, opacity = "0.80 0.70", float = true })
hl.window_rule({ name = "window-16", match = { class = "^(org.telegram.desktop)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-17", match = { class = "^(nm-connection-editor)$" }, opacity = "0.80 0.80" })
hl.window_rule({ name = "window-18", match = { class = "^(code-url-handler)$" }, opacity = "0.90 0.90" })
hl.window_rule({ name = "window-21", match = { title = "^(Media viewer)$" }, float = true })
hl.window_rule({ name = "window-22", match = { title = "^(Volume Control)$" }, float = true, move = "75 (monitor_h*0.44)" })
hl.window_rule({ name = "window-23", match = { title = "^(Picture-in-Picture)$" }, float = true })
hl.window_rule({ name = "window-24", match = { class = "^(Viewnior)$" }, float = true })
hl.window_rule({ name = "window-25", match = { title = "^(DevTools)$" }, float = true })
hl.window_rule({ name = "window-26", match = { class = "^(file_progress)$" }, float = true })
hl.window_rule({ name = "window-27", match = { class = "^(confirm)$" }, float = true })
hl.window_rule({ name = "window-28", match = { class = "^(dialog)$" }, float = true })
hl.window_rule({ name = "window-29", match = { class = "^(download)$" }, float = true })
hl.window_rule({ name = "window-30", match = { class = "^(notification)$" }, float = true })
hl.window_rule({ name = "window-31", match = { class = "^(error)$" }, float = true })
hl.window_rule({ name = "window-32", match = { class = "^(confirmreset)$" }, float = true })
hl.window_rule({ name = "window-33", match = { title = "^(Open File)$" }, float = true })
hl.window_rule({ name = "window-34", match = { title = "^(branchdialog)$" }, float = true })
hl.window_rule({ name = "window-35", match = { title = "^(Confirm to replace files).*$" }, float = true })
hl.window_rule({ name = "window-36", match = { title = "^(File Operation Progress).*$" }, float = true })
hl.window_rule({ name = "window-37", match = { title = "^(Phantom Wallet — Mozilla Firefox)$" }, float = true })

-- Fix the old title expression, which contained a literal "title:".
hl.window_rule({ name = "float-network-editor", match = { class = "^(nm-connection-editor)$" }, float = true })

-- One unambiguous namespace per layer rule.
for _, namespace in ipairs({ "eww-blur", "notifications", "launcher" }) do
    hl.layer_rule({
        name = "blur-" .. namespace,
        match = { namespace = namespace },
        blur = true,
        ignore_alpha = 0,
        xray = namespace == "eww-blur",
    })
end
