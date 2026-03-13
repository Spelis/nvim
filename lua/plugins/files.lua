return {
    {
        "stevearc/oil.nvim",
        dependencies = {
            "benomahony/oil-git.nvim",
            "nvim-tree/nvim-web-devicons"
        },
        opts = {
            default_file_explorer = true,
            view_options = {
                show_hidden = true,
            },
            keymaps = {
                ["<C-s>"] = { "<Esc><cmd>w<CR>" },
                ["q"] = { "actions.close", mode = "n" },
            },
            delete_to_trash = false,
        },
        cmd = "Oil",
        keys = {
            { "<leader>fo", "<cmd>Oil<CR>", desc = "Open File" },
        },
    },
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons"
        },
        lazy = false,
        config = function()
            require 'nvim-tree'.setup()
            vim.api.nvim_create_autocmd("BufEnter", {
                nested = true,
                callback = function()
                    if #vim.api.nvim_list_wins() == 1 then
                        local ft = vim.bo.filetype
                        if ft == "NvimTree" then
                            vim.cmd("quit")
                        end
                    end
                end,
            })
        end,
        keys = {
            { "<leader>e", "<cmd>NvimTreeToggle<CR>" }
        }
    }
}
