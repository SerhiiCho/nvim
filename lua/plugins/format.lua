-- https://github.com/stevearc/conform.nvim

return {
    "stevearc/conform.nvim",
    opts = {
        formatters_by_ft = {
            css = { "prettier" },
            go = { "gofmt" },
            html = { "prettier" },
            php = { "pint" },
            javascript = { "prettier" },
            javascriptreact = { "prettier" },
            typescriptreact = { "prettier" },
            typescript = { "prettier" },
            vue = { "prettier" },
            typescriptvue = { "prettier" },
            json = { "prettier" },
            jsonc = { "prettier" },
            lua = { "stylua" },
            mdx = { "prettier" },
            svelte = { "prettier" },
            yaml = { "prettier" },
            yml = { "prettier" },
        },
    },
    config = function(_, opts)
        local conform = require("conform")

        conform.setup(opts)

        vim.keymap.set('n', '<leader>ff', function()
            conform.format({ async = true, lsp_fallback = true })
        end, { desc = '[F]ormat [F]ile' })
    end
}
