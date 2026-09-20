-- https://github.com/mfussenegger/nvim-dap
-- https://github.com/leoluz/nvim-dap-go

local mappings = function(dap, go, ui)
    vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint)

    -- Continues execution to the current cursor.
    vim.keymap.set("n", "<leader>dd", dap.run_to_cursor)

    -- Eval var under cursor
    vim.keymap.set("n", "<leader>di", function()
        ui.eval(nil, { enter = true })
    end)

    vim.keymap.set("n", "<leader>dt", go.debug_test)
    vim.keymap.set("n", "<leader>ds", dap.disconnect)
    vim.keymap.set("n", "<leader>dc", dap.clear_breakpoints)
    vim.keymap.set("n", "<leader>dr", dap.restart)
    vim.keymap.set("n", "<F5>", dap.continue)
    vim.keymap.set("n", "<F10>", dap.step_over)
    vim.keymap.set("n", "<F11>", dap.step_into)
    vim.keymap.set("n", "<F12>", dap.step_out)

    dap.listeners.before.attach.dapui_config = function()
        ui.open()
    end
    dap.listeners.before.launch.dapui_config = function()
        ui.open()
    end
    dap.listeners.before.event_terminated.dapui_config = function()
        ui.close()
    end
    dap.listeners.before.event_exited.dapui_config = function()
        ui.close()
    end
end

return {
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "leoluz/nvim-dap-go",
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "williamboman/mason.nvim",
        },
        config = function()
            local dap = require("dap")
            local ui = require("dapui")
            local go = require("dap-go")

            go.setup()
            ui.setup({
                layouts = {
                    {
                        elements = {{ id = "scopes", size = 0.25 }},
                        size = 40,
                        position = "left",
                    },
                    {
                        elements = {},
                        size = 0,
                        position = "bottom",
                    },
                },
            })

            mappings(dap, go, ui)
        end,
    },
}
