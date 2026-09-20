local importGoPackages = function()
    if vim.fn.executable("goimports") ~= 1 then
        return
    end
    -- Save cursor position
    local save_cursor = vim.api.nvim_win_get_cursor(0)

    -- Run goimports
    vim.cmd("silent! %!goimports")

    -- Move one line down after restoring the position.
    -- Ensure its within bounds
    local new_line = math.min(save_cursor[1], vim.api.nvim_buf_line_count(0))
    vim.api.nvim_win_set_cursor(0, { new_line, save_cursor[2] })
end

-- Format Go file before write
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*.go",
    callback = function()
        vim.lsp.buf.format({ async = false })
        importGoPackages()
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "go" },
    callback = function()
        vim.opt_local.expandtab = false
    end,
})
