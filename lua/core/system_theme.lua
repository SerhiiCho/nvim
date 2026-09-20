local utils = require('utils')

local set_theme = function(handle)
    if not handle then
        print("[ERROR]: Can't detect system theme")
        return false
    end

    local theme = handle:read("*a")

    if theme:lower():match('dark') then
        vim.opt.background = "dark"
        -- vim.cmd("colorscheme sorbet")
    else
        vim.opt.background = "light"
        -- vim.cmd("colorscheme zellner")
    end

    handle:close()

    return true
end

local apply_system_theme = function()
    if utils.is_os("Linux") then
        local gnome_handle = io.popen('gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null')
        set_theme(gnome_handle)
    elseif utils.is_os("Darwin") then
        local mac_handle = io.popen("defaults read -g AppleInterfaceStyle 2>/dev/null")
        set_theme(mac_handle)
    else
        print("[ERROR]: For system theme, only Linux and Darwin supported")
    end
end

-- Keey the cursor in VIM style in insert mode
-- vim.o.guicursor = "n-v-c-sm-i-ci-ve:block,r-cr-o:hor20,a:blinkwait0-blinkoff0-blinkon0-Cursor/lCursor"
apply_system_theme()
