local function onStartup()

    hl.exec_cmd("hypridle") -- idle management
    hl.exec_cmd("swaync") -- notifications
    -- menu
    if menu == "anyrun" then
        hl.exec_cmd("anyrun daemon")
    elseif menu == "krunner" then
        hl.exec_cmd("krunner --daemon")
    end
    -- quickshell
    -- hl.exec_cmd("qs")
    hl.exec_cmd("waybar")

    -- Start the clipboard manager and persist clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store & wl-paste --type image --watch cliphist store")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
    hl.exec_cmd("sudo systemctl restart logid.service")
    hl.exec_cmd("firefox")

end
return onStartup
