-- Set <space> as the leader key
vim.g.mapleader = " "

-- Nerd Font
-- nice
vim.g.have_nerd_font = false

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Display line numbers in the left column
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.termguicolors = true

-- Move cursor to the split screen after splitting
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Change cursor type like 'block'
vim.opt.guicursor = "n-v-c-i:block"

-- Make :find and :edit search recursively in subdirectories
vim.opt.path:append("**")

-- Enable break indent for longs wrapping lines
vim.opt.breakindent = true

-- Disable word wrap
vim.opt.wrap = false

-- Enable undo history
vim.opt.undofile = true

-- Disable swap files
vim.opt.swapfile = false

-- Keep signcolumn on by default that is visible on the left of line numbers.
-- When there is an error or warning, you'll see a letter in that column
vim.opt.signcolumn = "yes"

-- A nice way to keep your code within a certain width
vim.opt.colorcolumn = "80"
-- VIM update time (200 is fine for most users)
vim.opt.updatetime = 100

-- Decrease mapped sequence wait time
-- Display which-key popup sooner
vim.opt.timeoutlen = 300

-- Show current mode in a status line, insert, visual
vim.opt.showmode = true

-- Preview substitutions live, as you type
vim.opt.inccommand = "split"

-- Ignore case when searching
vim.opt.ignorecase = true

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor
vim.opt.scrolloff = 0

-- Smoother mouse wheel / trackpad scrolling
vim.opt.mouse = "a"
vim.opt.mousescroll = "ver:1,hor:6"
vim.opt.smoothscroll = true

-- Hightlight all search results
vim.opt.hlsearch = true

-- Highlight search result as you type
vim.opt.incsearch = true

-- Highlight matching pairs of characters like brackets
vim.opt.showmatch = true

-- Enable enhanced menu completion when typing something
vim.opt.wildmenu = true

-- Spaces Tabs Settings
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt_local.expandtab = true
vim.opt.smartindent = true

-- Git Diff
vim.opt.diffopt:append('context:99999')

-- Don't fold chunks of text
vim.o.foldenable = false

-- Dispay Whitespace Characters
vim.opt.list = false
-- vim.opt.listchars = {
-- 	tab = "» ",
-- 	trail = "⋅",
-- 	nbsp = "␣",
-- 	space = "⋅",
-- }
