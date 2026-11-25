hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Adwaita")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "hyprqt6engine")
hl.env("GTK_THEME", "Adwaita:dark")
-- hl.env("SAL_USE_VCLPLUGIN", "kf6")

hl.on("hyprland.start", function()
    -- Apply GTK3, GTK4 & libadwaita theme, icons, cursor, and font
    hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface icon-theme 'Adwaita'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'Adwaita'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size 24")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface font-name 'Cantarell 11'")
    -- Remove minimize, maximize, and close buttons from GTK window titlebars
    hl.exec_cmd("gsettings set org.gnome.desktop.wm.preferences button-layout ':'")
end)
