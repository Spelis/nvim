local km = vim.keymap.set

km("n", "<Esc>", "<cmd>noh<CR>", { desc = "No highlight" })

km("n", "<C-s>", "<cmd>w<CR>", { desc = "Save current buffer" })
km("i", "<C-s>", "<Esc><cmd>w<CR>a", { desc = "Save current buffer" })

km("n", "D", vim.diagnostic.open_float, { desc = "Show diagnostics" })
km("n", "<C-k>", vim.lsp.buf.signature_help, { desc = "Show signature help" })
km("i", "<C-k>", vim.lsp.buf.hover, { desc = "Show Documentation" })

km("n", "<C-d>", "<C-d>zz")
km("n", "<C-u>", "<C-u>zz")
