local M = {}

---@return boolean
local function uses_containers()
    -- TODO: disable containers temporary
    return false
    -- local compose_file = vim.fn.getcwd() .. '/compose.yml'
    -- return vim.fn.filereadable(compose_file) == 1
end

function M.configure(att, cap)
    if not uses_containers() then
        vim.lsp.config('gopls', { on_attach = att, capabilities = cap })
        return
    end

    -- NOTE: stock nvim-lspconfig gopls root_dir shells `go env` on host,
    -- which fails with 0-local Go, so we use pure vim.fs markers here.
    vim.lsp.config('gopls', {
        cmd = { 'gopls-container' },
        filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
        root_dir = function(bufnr, on_dir)
            local markers = { 'go.mod', '.git' }
            local fname = vim.api.nvim_buf_get_name(bufnr)
            local dir = fname ~= '' and vim.fs.dirname(fname) or vim.fn.getcwd()
            local root = vim.fs.root(dir, markers) or dir
            on_dir(root)
        end,
        on_attach = att,
        capabilities = cap,
        settings = {
            gopls = {
                gofumpt = false,
                staticcheck = true,
                usePlaceholders = true,
            },
        },
    })

    vim.lsp.enable('gopls')
end

return M
