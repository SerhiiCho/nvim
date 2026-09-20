-- https://github.com/romgrk/barbar.nvim

vim.g.barbar_auto_setup = false

return {
    "romgrk/barbar.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    init = function()
        local opts = { noremap = true, silent = true }

        vim.keymap.set("n", "<leader>1", ":BufferGoto 1<cr>", opts)
        vim.keymap.set("n", "<leader>2", ":BufferGoto 2<cr>", opts)
        vim.keymap.set("n", "<leader>3", ":BufferGoto 3<cr>", opts)
        vim.keymap.set("n", "<leader>4", ":BufferGoto 4<cr>", opts)
        vim.keymap.set("n", "<leader>5", ":BufferGoto 5<cr>", opts)
        vim.keymap.set("n", "<leader>6", ":BufferGoto 6<cr>", opts)
        vim.keymap.set("n", "<leader>7", ":BufferGoto 7<cr>", opts)
        vim.keymap.set("n", "<leader>8", ":BufferGoto 8<cr>", opts)
        vim.keymap.set("n", "<leader>9", ":BufferGoto 9<cr>", opts)
        vim.keymap.set("n", "<leader>0", ":BufferLast<cr>", opts)
        vim.keymap.set("n", "<leader>tw", ":BufferClose!<cr>", opts)
        vim.keymap.set("n", "<leader>tt", ":BufferRestore<cr>", opts)
        vim.keymap.set("n", "<leader>tc", ":BufferPickDelete<cr>", opts)
        vim.keymap.set("n", "<leader>ta", ":BufferCloseAllButCurrent<cr>", opts)
    end,
    config = function()
        require("barbar").setup({
            maximum_padding = 1,
            animation = false,
            maximum_length = 23,

            -- Hide inactive buffers and file extensions. Other options are `alternate`, `current`, and `visible`
            hide = {
                extensions = false,
                inactive = false,
            },

            -- If true, new buffers will be inserted at the start/end of the list.
            insert_at_end = true,

            icons = {
                button = '',
                buffer_index = true,
                filetype = {
                    enabled = true,
                },
            },
        })
    end,
}
