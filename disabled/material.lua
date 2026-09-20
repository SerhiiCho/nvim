-- https://github.com/marko-cerovac/material.nvim

return {
    "marko-cerovac/material.nvim",
    config = function()
        require("material").setup({
            lualine_style = "default",
            styles = {
                comments = {
                    italic = true,
                },
            },
        })

        if vim.o.background == "dark" then
            vim.cmd("colorscheme material-darker")
        else
            vim.cmd("colorscheme material-lighter")
        end
    end,
}
