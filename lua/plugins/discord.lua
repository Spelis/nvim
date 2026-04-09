return {
	{
		"vyfor/cord.nvim",
		event = "VeryLazy",
		opts = {
			enabled = true,
			log_level = vim.log.levels.OFF,
			display = {
				theme = "default",
				flavor = "accent",
				view = "full",
				swap_fields = false,
				swap_icons = true,
			},
			timestamp = {
				enabled = false,
			},
			text = {
				file_browser = "Browsing files",
				terminal = "In terminal",
			},
			buttons = {
				{
					label = function(opts)
						return opts.repo_url and "View Repository" or "Website"
					end,
					url = function(opts)
						return opts.repo_url
					end,
				},
			},
		},
	},
}
