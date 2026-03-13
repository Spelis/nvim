return {
    {
        "folke/which-key.nvim",
        lazy = true,
        event = "VeryLazy", -- i wanted to lazy load it more but honestly couldn't find a way.
        config = function()
            local wk = require("which-key")
            wk.setup({ delay = 0 })
            local km = vim.keymap.set

            wk.add({
                { "<leader>f", group = "Find" },
                { "<leader>b", group = "Buffers" },
                { "<leader>d", group = "Debug" },
            })

            km("n", "<Esc>", "<cmd>noh<CR>", { desc = "No highlight" })
            km("n", "?", "<cmd>WhichKey<CR>")

            km("n", "<leader>l", "<cmd>Lazy<CR>", { desc = "Open Lazy" })

            km("n", "<leader>fn", "<cmd>ene | startinsert<CR>", { desc = "New File" })

            km("n", "<C-s>", "<cmd>w<CR>", { desc = "Save current buffer" })
            km("i", "<C-s>", "<Esc><cmd>w<CR>a", { desc = "Save current buffer" })

            km("n", "D", vim.diagnostic.open_float, { desc = "Show diagnostics" })
            km("n", "K", vim.lsp.buf.hover, { desc = "Show documentation" })
            km("n", "H", vim.lsp.buf.signature_help, { desc = "Show signature help" })
            km("i", "<C-k>", vim.lsp.buf.hover, { desc = "Show Documentation" })

            km("n", "<leader>bk", "<cmd>bd!<cr>", { desc = "Kill Buffer" })
            km("n", "<leader>bn", "<cmd>bn!<cr>", { desc = "Next Buffer" })
            km("n", "<leader>bp", "<cmd>bp!<cr>", { desc = "Previous Buffer" })
        end,
    },
}
