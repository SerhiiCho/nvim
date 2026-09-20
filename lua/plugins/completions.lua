-- https://github.com/hrsh7th/nvim-cmp
-- https://github.com/L3MON4D3/LuaSnip
-- https://github.com/saadparwaiz1/cmp_luasnip

return {
    { "hrsh7th/cmp-nvim-lsp" },
    {
        "L3MON4D3/LuaSnip",
        dependencies = {
            "saadparwaiz1/cmp_luasnip",
        },
    },
    {
        "hrsh7th/nvim-cmp",
        config = function()
            local cmp = require("cmp")
            local ls = require("luasnip")

            local opts = { silent = true, remap = false }

            vim.keymap.set("i", "<C-l>", function()
                ls.jump(1)
            end, opts)
            vim.keymap.set("i", "<C-j>", function()
                ls.jump(-1)
            end, opts)

            -- Load my custom snippets
            require("luasnip.loaders.from_snipmate").lazy_load({
                paths = { "~/dotfiles/.config/nvim/snippets" },
            })

            cmp.setup({
                snippet = {
                    expand = function(args)
                        -- Snippet engine that is used to expand snippets
                        require("luasnip").lsp_expand(args.body)
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-k>"] = cmp.mapping.select_prev_item(),
                    ["<C-j>"] = cmp.mapping.select_next_item(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                }, {
                    { name = "buffer" },
                }),
            })
        end,
    },
}
