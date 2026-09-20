local augroup = vim.api.nvim_create_augroup("UserConfig", {})

-- Highlight when yanking text
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking text",
    group = augroup,
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- Format file before writing
-- vim.api.nvim_create_autocmd("BufWritePre", {
--     pattern = { "*.ts", "*.js" },
--     group = augroup,
--     callback = function()
--         vim.lsp.buf.format({ async = false })
--     end,
-- })

-- Enable word wrap for some files
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "text" },
    group = augroup,
    callback = function()
        vim.opt.wrap = true      -- Enable word wrap
        vim.opt.linebreak = true -- Prevent breaking words in half
    end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = { "*.html", "*.tw", "*.css" },
    callback = function()
        vim.bo.eol = false
        vim.bo.fixeol = false
    end,
})

-- Create Session.vim file every time when existing editor
vim.api.nvim_create_autocmd("VimLeavePre", {
    group = augroup,
    callback = function()
        vim.cmd("mksession!")
    end,
})
