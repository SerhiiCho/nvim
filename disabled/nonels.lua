-- https://github.com/nvimtools/none-ls.nvim

return {
    "nvimtools/none-ls.nvim",
    config = function()
        local null_ls = require("null-ls")
        local utils = require("null-ls.utils")

        null_ls.setup({
            sources = {
                null_ls.builtins.formatting.stylua.with({
                    extra_args = {
                        "--indent-type=Spaces",
                        "--indent-width=4",
                        "--quote-style=AutoPreferDouble", -- or "ForceDouble"
                        "--column-width=120",
                    },
                }),

                null_ls.builtins.formatting.pint.with({
                    runtime_condition = function(params)
                        local root = utils.root_pattern("pint.json")(params.bufname)
                        return root and utils.path.exists(root)
                    end,
                }),
            },
        })

        vim.keymap.set("n", "<leader>ff", vim.lsp.buf.format, {})
    end,
}
