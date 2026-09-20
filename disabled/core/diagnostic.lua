vim.diagnostic.config({
    virtual_text = false,
    virtual_lines = {
        only_current_line = true,
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "●",
            [vim.diagnostic.severity.WARN] = "●",
            [vim.diagnostic.severity.INFO] = "●",
            [vim.diagnostic.severity.HINT] = "●",
        },
        linehl = {
            [vim.diagnostic.severity.ERROR] = 'DiagnosticSignError',
            [vim.diagnostic.severity.WARN] = 'WarnMsg',
            [vim.diagnostic.severity.INFO] = 'InfoMsg',
            [vim.diagnostic.severity.HINT] = 'HintMsg',
        },
        numhl = {
            [vim.diagnostic.severity.ERROR] = 'ErrorMsg',
            [vim.diagnostic.severity.WARN] = 'WarningMsg',
            [vim.diagnostic.severity.INFO] = 'InfoMsg',
            [vim.diagnostic.severity.HINT] = 'HintMsg',
        },
    },
})
