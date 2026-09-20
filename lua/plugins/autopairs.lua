-- https://github.com/windwp/nvim-autopairs

return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    dependencies = { "hrsh7th/nvim-cmp" },
    config = function()
        local autopairs = require("nvim-autopairs")

        autopairs.setup({
            -- enabled treesitter
            check_ts = true,
            ts_config = {
                -- don't add pairs in lua string nodes
                lua = { "string" },
                -- don't add pairs in js template_string nodes
                javascript = { "template_string" },
            },
        })

        local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        local cmp = require("cmp")

        -- make autopairs and complition work together
        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
}
