-- statuslineAdd commentMore actions
-- %<                                             trim from here
-- %{fugitive#head()}                             name of the current branch (needs fugitive.vim)
-- %f                                             path+filename
-- %m                                             check modifi{ed,able}
-- %r                                             check readonly
-- %w                                             check preview window
-- %=                                             left/right separator
-- %l/%L,%c                                       rownumber/total,colnumber
-- %{&fileencoding?&fileencoding:&encoding}       file encoding
-- %p                                             cursor position vertically in percentage

vim.api.nvim_set_hl(0, 'MyGitBranch', { fg = '#ffffff', bg = '#037ca8', bold = true })

-- GitHub theme uses a near-black fg for StatusLine; make text readable.
local statusline_hl = vim.api.nvim_get_hl(0, { name = 'StatusLine' })
local statusline_fg = vim.o.background == 'dark' and '#e6edf3' or '#1f2328'
vim.api.nvim_set_hl(0, 'StatusLine', { fg = statusline_fg, bg = statusline_hl.bg })

local git_branch = "%#MyGitBranch# %<%{get(b:, 'gitsigns_head', '')} %*"

vim.opt.statusline = git_branch .. " %f %m %r %w %= %{&fileencoding?&fileencoding:&encoding} | Col %c | %p%% "
