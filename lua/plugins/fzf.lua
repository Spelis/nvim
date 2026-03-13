return {
    {
        "nvim-telescope/telescope.nvim",
        cmd = "Telescope",
        lazy = true,
        dependencies = {
            "nvim-lua/plenary.nvim",
            {
                "nvim-telescope/telescope-fzf-native.nvim",
                build = "make",
                lazy = true,
            },
        },
        opts = {
            defaults = {
                -- kill the UI glitter
                prompt_prefix = "> ",
                selection_caret = "> ",
                entry_prefix = "  ",

                -- fzf-ish behavior
                sorting_strategy = "descending",

                -- less noise
                border = true,

                -- keymaps that feel sane
                mappings = {
                    i = {
                        ["<C-j>"] = "move_selection_next",
                        ["<C-k>"] = "move_selection_previous",
                        ["<Esc>"] = "close",
                    },
                },
            },

            pickers = {
                -- no previews = fast + clean
                find_files = { previewer = true },
                buffers = { previewer = false },
                oldfiles = { previewer = false },
            },
        },
        config = function(_, opts)
            require("telescope").setup(opts)
            require("telescope").load_extension("fzf")
        end,
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<cr>",           desc = "Find Files" },
            { "<leader>fb", "<cmd>Telescope buffers<cr>",              desc = "Buffers" },
            { "<leader>fr", "<cmd>Telescope oldfiles<cr>",             desc = "Recent Files" },
            { "<leader>ft", "<cmd>Telescope live_grep<cr>",            desc = "Find Text" },
            { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>" },
            { "<leader>fw", "<cmd>Telescope lsp_workspace_symbols<cr>" },
        },
    },
}
