local M = {}

function M.configure(att, cap)
    vim.lsp.config('lua_ls', {
        on_attach = att,
        capabilities = cap,
        settings = {
            Lua = {
                format = {
                    enable = true,
                    defaultConfig = {
                        indent_style = "space",
                        indent_size = 4,
                    },
                },
                diagnostics = {
                    globals = { "vim" },
                },
            },
        },
    })
end

return M
