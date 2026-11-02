-- https://github.com/catppuccin/nvim

return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            background = {
                light = "latte",
                dark = "mocha",
            },
            styles = {
                comments = {},
                conditionals = {},
            },
            integrations = {
                cmp = true,
                gitsigns = true,
                treesitter = true,
                nvimtree = false,
            },
        })

        if vim.o.background == "dark" then
            vim.cmd.colorscheme("catppuccin-mocha")
        else
            vim.cmd.colorscheme("catppuccin")
        end
    end,
}
