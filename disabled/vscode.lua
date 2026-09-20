-- https://github.com/Mofiqul/vscode.nvim

return {
    "Mofiqul/vscode.nvim",
    config = function()
        local vscode = require("vscode")
        vscode.load(vim.o.background)
    end,
}
