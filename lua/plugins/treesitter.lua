-- https://github.com/nvim-treesitter/nvim-treesitter

return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main",
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup({})

        -- local langs = {
        --     "c",
        --     "lua",
        --     "vim",
        --     "query",
        --     "javascript",
        --     "typescript",
        --     "tsx",
        --     "html",
        --     "css",
        --     "scss",
        --     "php",
        --     "phpdoc",
        --     "go",
        --     "vue",
        --     "dockerfile",
        -- }
        -- require("nvim-treesitter").install(langs)

        vim.api.nvim_create_autocmd('FileType', {
            callback = function()
                -- Enable treesitter highlighting and disable regex syntax
                pcall(vim.treesitter.start)
            end,
        })
    end,
}
