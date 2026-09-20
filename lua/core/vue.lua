vim.api.nvim_create_augroup("VueFileSettings", { clear = true })

-- Add an autocommand to set commentstring for .vue files
vim.api.nvim_create_autocmd("FileType", {
    group = "VueFileSettings",
    pattern = "vue",
    callback = function()
        vim.bo.commentstring = "<!-- %s -->"
        vim.wo.wrap = false  -- setlocal nowrap
    end,
})

