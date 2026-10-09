-- https://github.com/williamboman/mason.nvim
-- https://github.com/williamboman/mason-lspconfig.nvim
-- https://github.com/neovim/nvim-lspconfig

local servers = {
    "vue_ls",       -- vue 3
    "lua_ls",       -- lua
    "ts_ls",        -- typescript
    "html",         -- html
    "cssls",        -- css
    "tailwindcss",  -- tailwindcss
    "intelephense", -- php
    "somesass_ls",  -- sass
    "bashls",       -- bash
    "yamlls",       -- yaml
    "gopls",        -- go
    "emmet_language_server",
}

return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = servers,
            })
        end,
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            local opts = { noremap = true }

            local att = function(_, bufnr)
                opts.buffer = bufnr

                vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                vim.keymap.set("n", "gd", function()
                    vim.lsp.buf.definition({
                        on_list = function(options)
                            if #options.items == 0 then
                                vim.notify("No definition found", vim.log.levels.WARN)
                                return
                            end
                            vim.fn.setqflist({}, " ", { title = options.title, items = options.items })
                            vim.cmd("cfirst")
                            vim.cmd("cclose")
                        end,
                    })
                end, opts)
                vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
                vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
                vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

                vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
                vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
            end

            local cap = require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config('tailwindcss', {
                filetypes = { 'html', 'css', 'javascript', 'typescript', 'vue', 'textwire' },
                settings = {
                    tailwindCSS = {
                        includeLanguages = {
                            textwire = "html",
                        },
                    },
                },
                on_attach = att,
                capabilities = cap,
            })

            vim.lsp.config('cssls', { on_attach = att, capabilities = cap })
            vim.lsp.config('somesass_ls', { on_attach = att, capabilities = cap })
            vim.lsp.config('bashls', { on_attach = att, capabilities = cap })

            vim.lsp.config('emmet_language_server', {
                filetypes = { 'html', 'textwire' },
                capabilities = cap,
            })

            require("core.lsp.lua").configure(att, cap)
            require("core.lsp.php").configure(att, cap)
            require("core.lsp.ts").configure(att, cap)
            require("core.lsp.go").configure(att, cap)
        end,
    },
}
