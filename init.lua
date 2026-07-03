vim.g.mapleader = " "

require("lazy_bootstrap")
require("lazy").setup("plugins", { defaults = { lazy = true }, change_detection = { enabled = false } })

vim.o.scrolloff = 10
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.signcolumn = "yes"
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.expandtab = false
vim.o.smartindent = true
vim.o.showmode = false
vim.o.cmdheight = 1
vim.opt.clipboard:append("unnamedplus")
vim.o.title = true
vim.o.titlestring = "Neovim - %t : %<%{getcwd()}"

-- Inlay hints, duh.
vim.lsp.inlay_hint.enable(true)
vim.keymap.set("n", "<leader>ih", function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end)

vim.lsp.codelens.enable()

require("auspec").load_dir_modules("autocmds")

require("keymaps")
