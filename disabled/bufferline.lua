-- https://github.com/akinsho/bufferline.nvim

return {
    "akinsho/bufferline.nvim",
    config = function()
        require("bufferline").setup {
            options = {
                diagnostics = "nvim_lsp",
                diagnostics_indicator = function(count, level, _, _)
                    local icon = level:match "error" and " " or " "
                    return " " .. icon .. count
                end,
            },
        }

        local opts = { silent = true }
        vim.keymap.set("n", "<leader>l", ":BufferLineCycleNext<CR>", opts)
        vim.keymap.set("n", "<leader>h", ":BufferLineCyclePrev<CR>", opts)
        vim.keymap.set("n", "<leader>p", ":BufferLinePick<CR>", opts)
        vim.keymap.set("n", "<leader>c", ":BufferLinePickClose<CR>", opts)
        vim.keymap.set("n", "<leader>w", ":bd!<CR>", opts)
    end,
}
