return {
    "textwire/textwire.nvim",
    --dir = "/home/serhii/www/github/textwire/textwire.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },
    build = function()
        require("textwire").build()
    end,
}
