return {
    {
        "lewis6991/gitsigns.nvim",
        event = "BufReadPre",
        opts = {}
    },
    {
        "NeogitOrg/neogit",
        cmd = "Neogit",
        lazy = true,
        keys = {
            { "<leader>g", "<cmd>Neogit<CR>" },
        },
        dependencies = { { "nvim-lua/plenary.nvim", lazy = true } },
    },
}
