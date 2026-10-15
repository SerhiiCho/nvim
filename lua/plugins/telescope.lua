-- https://github.com/nvim-telescope/telescope.nvim

return {
    "nvim-telescope/telescope.nvim",
    version = '*',
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
        local builtin = require("telescope.builtin")
        local telescope = require("telescope")
        local actions = require("telescope.actions")

        local file_ignore_patterns = {
            "yarn%.lock",
            "node_modules/",
            "dist/",
            "%.git/",
            "%.gitlab/",
            "build/",
            "target/",
            "package%-lock%.json",
            "vendor/.*",
        }

        telescope.load_extension("fzf")

        telescope.setup({
            defaults = {
                layout_strategy = "horizontal",
                layout_config = {
                    horizontal = {
                        prompt_position = "top",
                        width = { padding = 0 },
                        height = { padding = 0 },
                        preview_width = 0.5,
                    },
                },
                mappings = {
                    i = {
                        ["<C-k>"] = actions.move_selection_previous,
                        ["<C-j>"] = actions.move_selection_next,
                    },
                },
            },
            extensions = {
                fzf = {},
            },
        })

        local get_opts = function(desc)
            return { noremap = true, desc = desc }
        end

        vim.keymap.set("n", "<C-p>", function()
            builtin.find_files({
                hidden = true,
                file_ignore_patterns = { "^.git/", "^.vscode/" }
            })
        end, get_opts("[S]earch [F]iles"))

        vim.keymap.set("n", "<leader>sw", builtin.grep_string, get_opts("[S]earch [B]uffers"))
        vim.keymap.set("n", "<leader>sh", builtin.help_tags, get_opts("[S]earch [H]elp"))
        vim.keymap.set("n", "<leader>sd", builtin.diagnostics, get_opts("[S]earch [D]iagnostics"))
        vim.keymap.set('n', '<leader>sc', builtin.git_status, get_opts('[S]earch [C]canges'))

        vim.keymap.set("n", "<leader>sg", function()
            builtin.live_grep({
                file_ignore_patterns = file_ignore_patterns,
            })
        end, get_opts("[S]earch by [G]rep"))

        vim.keymap.set("n", "<leader>so", function()
            builtin.lsp_document_symbols({ symbols = { "Method", "Function" } })
        end, get_opts("[S]earch [O]utline"))
    end,
}
