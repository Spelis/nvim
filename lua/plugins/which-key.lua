return {
    {
        "folke/which-key.nvim",
        lazy = true,
        event = "VeryLazy", -- i wanted to lazy load it more but honestly couldn't find a way.
        config = function()
            local wk = require("which-key")
            wk.setup({})
            local km = vim.keymap.set

            wk.add({
                { "<leader>f", group = "Find" },
            })

            km("n", "<Esc>", "<cmd>noh<CR>", { desc = "No highlight" })
            km("n", "?", "<cmd>WhichKey<CR>")

            km("n", "<C-s>", "<cmd>w<CR>", { desc = "Save current buffer" })
            km("i", "<C-s>", "<Esc><cmd>w<CR>a", { desc = "Save current buffer" })

            km("n", "D", vim.diagnostic.open_float, { desc = "Show diagnostics" })
            km("n", "<C-k>", vim.lsp.buf.signature_help, { desc = "Show signature help" })
            km("i", "<C-k>", vim.lsp.buf.hover, { desc = "Show Documentation" })
        end,
    },
}
