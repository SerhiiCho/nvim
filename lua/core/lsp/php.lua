local M = {}

local utils = require("utils")

function M.configure(att, cap)
    vim.lsp.config('intelephense', {
        on_attach = att,
        capabilities = cap,
        init_options = {
            licenseKey = utils.get_intelephense_license(),
        },
        settings = {
            intelephense = {
                stubs = utils.wordpress_stubs(),
                environment = {
                    includePaths = utils.intelephense_include_paths(),
                },
                files = {
                    maxSize = 1000000,
                    exclude = {
                        "**/node_modules/**",
                        "**/.git/**",
                        "**/.github/**",
                    },
                }
            },
        },
    })
end

return M
