vim.keymap.set("v", "cp", '"+y', {
    desc = "Copy from visual mode to system clipboard",
    noremap = true,
})

vim.keymap.set("t", "<leader><Esc>", '<C-\\><C-n>', {
    desc = "Exit insert mode in terminal mode",
    noremap = true,
})

-- Apply nowrap to all buffers
vim.keymap.set("n", "<leader>nw", ":bufdo set nowrap<cr>")

vim.keymap.set("n", "<C-j>", ":cnext<cr>")
vim.keymap.set("n", "<C-k>", ":cprev<cr>")

vim.keymap.set("n", "<Esc>", "<C-\\><C-n>")

-- Git
vim.keymap.set("n", "<leader>ga", ":!git add %<cr>", { desc = "[G]it [A]dd current file", noremap = true, silent = true })

-- Excecute files for different languages
vim.keymap.set("n", ",,", ":w | !php %<cr>", { noremap = true, silent = true })
vim.keymap.set("n", ",py", ":w | !python3 %<cr>", { noremap = true, silent = true })
vim.keymap.set("n", ",js", ":w | !node %<cr>", { noremap = true, silent = true })
vim.keymap.set("n", ",go", ":w | !go run %<cr>", { noremap = true, silent = true })
vim.keymap.set("n", ",sh", ":w | !./%<cr>", { noremap = true, silent = true })
vim.keymap.set("n", ",gh", ":w | !ghci %<cr>", { noremap = true, silent = true })
vim.keymap.set("n", ",c", ":w | !gcc % -o temporary && ./temporary && rm temporary<cr>",
    { noremap = true, silent = true })

-- Remove highlight after search has been done
vim.keymap.set("n", "<leader><leader>", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- Save and Restore VIM sessions
-- vim.keymap.set("n", "<leader>ss", ":mksession!<CR>", { desc = "[S]tart/[S]ave session" })
vim.keymap.set("n", "<leader>sl", ":source Session.vim<CR>", { desc = "[S]ession [L]oad" })
