return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			delay = 0,

			plugins = {
				spelling = { enabled = true },
				presets = {
					operators = true,
					motions = true,
					text_objects = true,
					windows = true,
					nav = true,
					z = true,
					g = true,
				},
			},

			-- Window styling
			win = {
				border = "none",
				padding = { 0, 0 },
			},

			layout = {
				align = "bottom",
			},
		},
	},
}
