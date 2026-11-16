require("core.vim_options") -- should be first
require("core.golang")
require("core.mappings")
require("core.system_theme")
require("core.autocmd")
require("core.lazy")
require("core.vue")
require("core.highlight")
require("core.tabs_spaces")
require("core.status_line")

-- Preserve syntax highlight in Gitdiff tool
--vim.api.nvim_set_hl(0, 'DiffAdd', { bg = "#263328" })

vim.cmd(":Copilot disable")
