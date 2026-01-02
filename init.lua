vim.g.start_time = vim.loop.hrtime()

vim.g.mapleader = " "
vim.g.maplocalleader = ","

vim.deprecate = function() end -- Hide deprecation warnings, they're annoying as fuck.

-- Bootstrap Lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
	ui = {
		border = "",
		pills = true,
		title = "Lazy",
		icons = {
			cmd = "[cmd]",
			config = "[cfg]",
			event = "[evt]",
			ft = "[ft]",
			init = "[init]",
			import = "[imp]",
			keys = "[key]",
			lazy = "",
			loaded = "[*]",
			not_loaded = "[ ]",
			plugin = "[plug]",
			runtime = "[rt]",
			source = "[src]",
			start = "[start]",
			task = "[task]",
		},
	},
	performance = {
		rtp = {
			disabled_plugins = {
				"netrwPlugin",
				"editorconfig",
				"spellfile",
				"gzip",
				"tarPlugin",
				"zipPlugin",
				"tutor",
				"tohtml",
			},
		},
	},
	change_detection = { enabled = false },
	checker = { enabled = false },
	debug = false,
	defaults = {},
	dev = {},
	diff = {},
	git = {},
	headless = {},
	install = {},
	local_spec = false,
	lockfile = vim.fn.stdpath("config") .. "lazy-lock.json",
	pkg = {},
	profiling = {},
	readme = {},
	rocks = {},
	root = vim.fn.stdpath("data") .. "/lazy",
	spec = {},
	state = vim.fn.stdpath("state") .. "/lazy/state.json",
	concurrency = (vim.uv.available_parallelism() * 2) or nil,
})

vim.opt.foldlevel = 1000 -- Don’t fold anything unless I do it
vim.opt.foldlevelstart = 1000 -- Make sure it doesn’t start folded

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cmdheight = 1
vim.opt.laststatus = 3 -- Global status.
vim.opt.mouse = "a"
vim.opt.cursorline = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4 -- >> and << size
vim.opt.expandtab = true -- turn tabs into spaces
vim.opt.smartindent = true
vim.o.shortmess = "tToOCFIs"
vim.opt.signcolumn = "yes" -- Forces the bar left of the line number to always be visible. Houses git status and diagnostics
vim.cmd([[set clipboard+=unnamedplus]]) -- Use system clipboard when yanking and stuff.
vim.api.nvim_set_hl(0, "MsgArea", { bg = "#282828" }) -- Set commandline background
vim.cmd([[colorscheme tairiki]])
vim.opt.title = true
vim.opt.titlestring = "Neovim - %t : %<%{getcwd()}"

if vim.g.neovide then
	vim.g.neovide_refresh_rate = 165
	vim.o.guifont = "DepartureMono Nerd Font:h7"
	vim.g.neovide_cursor_smooth_blink = true
	vim.g.neovide_cursor_vfx_mode = "pixiedust"
	vim.g.neovide_cursor_vfx_particle_density = 10
end
