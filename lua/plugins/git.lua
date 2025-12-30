return {
	{
		"lewis6991/gitsigns.nvim",
		event = "BufReadPre",
	},
	{
		"f-person/git-blame.nvim",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			require("gitblame").setup({
				enabled = true,
				highlight_group = "GitBlameHL",
				delay = 0,
			})

			vim.api.nvim_set_hl(0, "GitBlameHL", {
				fg = vim.api.nvim_get_hl(0, { name = "Comment" }).fg,
				bg = vim.api.nvim_get_hl(0, { name = "CursorLine" }).bg,
			})
		end,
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
