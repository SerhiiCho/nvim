vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_preview = 1
vim.g.netrw_winsize = 30
vim.g.netrw_bufsettings = 'noma nomod nu rnu nobl nowrap ro'
vim.g.netrw_keepdir = 0
vim.g.netrw_localcopydircmd = 'cp -r'

vim.keymap.set("n", "<leader>ex", ":Ex<cr>", {
	desc = "Open file explorer",
	noremap = true,
})

vim.keymap.set("n", "<C-\\>", ":Lex<cr>", {
	desc = "Open file explorer as a sidebar",
	noremap = true,
})
