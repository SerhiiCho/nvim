-- https://github.com/Mofiqul/dracula.nvim

return {
    "Mofiqul/dracula.nvim",
    opts = {
        colorscheme = "dracula",
    },
    config = function()
        if vim.o.background == "dark" then
            vim.cmd("colorscheme dracula")
        else
            vim.cmd("colorscheme shine")
        end
    end,
}
