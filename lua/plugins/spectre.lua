-- https://github.com/nvim-pack/nvim-spectre

local utils = require("utils")

return {
    "nvim-pack/nvim-spectre",
    config = function()
        local sed_engine_args = { "-i" } -- Default for Linux

        if utils.is_os("Darwin") then
            sed_engine_args = { "-i", "" } -- Empty string for no backup
        end

        require("spectre").setup({
            replace_engine = {
                ["sed"] = {
                    cmd = "sed",
                    args = sed_engine_args,
                },
            },
        })

        vim.keymap.set("n", "<leader>rr", ':lua require("spectre").toggle()<CR>', {
            desc = "[R]eplace",
        })

        vim.keymap.set("n", "<leader>rw", ':lua require("spectre").open_visual({select_word=true})<CR>', {
            noremap = true,
            desc = "[R]eplace the current [w]ord",
        })

        vim.keymap.set("v", "<leader>rw", '<esc>:lua require("spectre").open_visual()<CR>', {
            desc = "[R]eplace the current [w]ord",
        })

        vim.keymap.set("n", "<leader>rf", ':lua require("spectre").open_file_search({select_word=true})<CR>', {
            desc = "[R]eplace the current [f]ile",
        })
    end,
}
