return {
	{
		"oribarilan/lensline.nvim",
		tag = "2.0.0", -- or: branch = 'release/2.x' for latest non-breaking updates
		event = "LspAttach",
		opts = {
			profiles = {
				{
					name = "idkman",
					providers = {
						{
							name = "usages",
							enabled = true,
							include = { "refs" },
							breakdown = true,
							show_zero = true,
							labels = {
								refs = "refs",
								impls = "impls",
								defs = "defs",
								usages = "usages",
							},
							icon_for_single = "󰌹 ",
							inner_separator = ", ",
						},
						{
							name = "last_author",
							enabled = true, -- enabled by default with caching optimization
							cache_max_files = 50, -- maximum number of files to cache blame data for (default: 50)
						},
						{
							name = "diagnostics",
							enabled = true,
							min_level = "ERROR",
						},
					},
					style = {
						separator = " | ",
						highlight = "Comment",
						prefix = "",
						placement = "inline",
						use_nerdfont = true,
						render = "all",
					},
				},
			},
		},
	},
}
