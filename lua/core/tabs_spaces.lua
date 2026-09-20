-- Override for specific filetypes
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "sass", "scss", "css" },
    command = "setlocal tabstop=4 shiftwidth=4",
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "yml", "yaml" },
    command = "setlocal tabstop=2 shiftwidth=2",
})
