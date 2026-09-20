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

local git_branch = "%#MyGitBranch# %<%{get(b:, 'gitsigns_head', '')} %*"

vim.opt.statusline = git_branch .. " %f %m %r %w %= %{&fileencoding?&fileencoding:&encoding} | Col %c | %p%% "
