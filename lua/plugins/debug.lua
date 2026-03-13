return {
    {
        "mfussenegger/nvim-dap",
        keys = {
            {
                "<leader>dc",
                function()
                    require("dap").continue()
                end,
                desc = "DAP continue/start",
            },
            {
                "<leader>da",
                function()
                    require("dap").step_over()
                end,
                desc = "DAP step over",
            },
            {
                "<leader>di",
                function()
                    require("dap").step_into()
                end,
                desc = "DAP step into",
            },
            {
                "<leader>do",
                function()
                    require("dap").step_out()
                end,
                desc = "DAP step out",
            },
            {
                "<leader>db",
                function()
                    require("dap").toggle_breakpoint()
                end,
                desc = "DAP breakpoint",
            },
        },
        lazy = true,
        config = function()
            local dap = require("dap")
            require('dap.ext.vscode').load_launchjs()

            vim.fn.sign_define("DapBreakpoint", {
                text = "●",
                texthl = "DiagnosticError",
            })

            vim.fn.sign_define("DapStopped", {
                text = "▶",
                texthl = "DiagnosticWarn",
            })

            dap.adapters.lldb = {
                type = "executable",
                command = "lldb-dap",
                name = "lldb",
            }

            dap.configurations.c = {
                {
                    name = "Launch",
                    type = "lldb",
                    request = "launch",
                    program = function()
                        return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
                    end,
                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                    args = {},
                },
            }

            dap.configurations.cpp = dap.configurations.c
        end,
    },
    {
        "theHamsta/nvim-dap-virtual-text",
        dependencies = { "mfussenegger/nvim-dap" },
        lazy = true,
        opts = {
            commented = true,
        },
    },
}
