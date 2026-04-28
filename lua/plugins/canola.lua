return {
	{
		"barrettruth/canola.nvim", -- updated Oil fork
		dependencies = {
			"benomahony/oil-git.nvim",
			"nvim-mini/mini.icons",
		},
		config = function()
			require("oil").setup({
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
			})
		end,
		cmd = "Oil",
		keys = {
			{ "<leader>fo", "<cmd>Oil<CR>", desc = "Open File" },
		},
	},
}
