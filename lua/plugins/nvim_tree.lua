-- https://github.com/nvim-tree/nvim-tree.lua

-- disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("nvim-tree").setup({
            sync_root_with_cwd = true,
            update_focused_file = {
                enable = true,
            },
            view = {
                relativenumber = true,
                width = 40,
            },
            renderer = {
                special_files = {},
            },
            filters = {
                git_ignored = false,
                custom = {
                    ".DS_Store",
                },
            },
        })

        vim.keymap.set("n", "<C-\\>", ":NvimTreeToggle<cr>", {
            desc = "Open Nvim tree",
            silent = true,
            noremap = true,
        })
    end,
}
