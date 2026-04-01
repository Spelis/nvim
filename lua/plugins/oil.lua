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
            delete_to_trash = true
        },
        cmd = "Oil",
        keys = {
            { "<leader>fo", "<cmd>Oil<CR>", desc = "Open File" },
        }
    }
}
