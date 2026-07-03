return {
	{
		"barrettruth/canola.nvim", -- updated Oil fork
		dependencies = {
			"benomahony/oil-git.nvim",
			"JezerM/oil-lsp-diagnostics.nvim",
			"nvim-mini/mini.icons",
		},
		main = "oil",
		opts = {
			default_file_explorer = true,
			view_options = {
				show_hidden = true,
			},
			keymaps = {
				["<C-s>"] = { "<Esc><cmd>w<CR>" },
				["q"] = { "actions.close", mode = "n" },
			},
			delete_to_trash = true,
			skip_confirm_for_simple_edits = true,
			columns = {
				"permissions",
				"size",
				"mtime",
				"icon",
			},
		},
		cmd = "Oil",
		keys = {
			{ "<leader>fo", "<cmd>Oil<CR>", desc = "Open File" },
		},
	},
}
