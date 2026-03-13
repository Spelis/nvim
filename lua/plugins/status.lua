return {
    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        opts = {
            options = {
                component_separators = "|",
                section_separators = "",
                globalstatus = false,
            },
            sections = {
                lualine_a = {
                    {
                        "mode",
                        fmt = function(mode)
                            local map = {
                                NORMAL = "NOR",
                                INSERT = "INS",
                                VISUAL = "VIS",
                                ["V-LINE"] = "VIS-L",
                                ["V-BLOCK"] = "VIS-B",
                                REPLACE = "REP",
                                COMMAND = "CMD",
                                TERMINAL = "TRM",
                            }
                            return map[mode] or mode
                        end,
                    },
                },
                lualine_b = {
                    {
                        "branch",
                        on_click = function()
                            vim.cmd("Neogit branch")
                        end,
                    },
                    { "location" },
                },
                lualine_c = {
                    {
                        "filename",
                        path = 2,
                        file_status = true,
                        newfile_status = true,
                        symbols = {
                            modified = "*",
                            readonly = "!",
                            unnamed = "Unnamed",
                            newfile = "+",
                        },
                        on_click = function()
                            vim.cmd("Oil")
                        end,
                    },
                },
                lualine_x = { { "filetype" } },
                lualine_y = { {
                    "diff",
                    on_click = function()
                        vim.cmd("Neogit diff")
                    end,
                } },
                lualine_z = { { "diagnostics" } },
            },
            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = {
                    {
                        "filename",
                        path = 2,
                    },
                },
                lualine_x = {},
                lualine_y = {},
                lualine_z = {},
            },
        },
    },
}
