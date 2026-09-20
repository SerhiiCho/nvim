local M = {}

function M.configure()
    vim.lsp.config('laravel_ls', {
        name = "laravel-ls",
        cmd = { "~/.local/share/nvim/mason/bin/laravel-ls" },
        root_dir = vim.fn.getcwd(),
        filetypes = { 'php', 'blade' },
    })

    vim.lsp.enable('laravel_ls')
end

return M
