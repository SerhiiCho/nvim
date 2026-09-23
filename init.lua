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

vim.cmd(":Copilot disable")
