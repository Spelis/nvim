return {
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				component_separators = { left = "|", right = "|" },
				section_separators = { left = nil, right = nil },
				globalstatus = false,
			},
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(mode)
							local map = {
								NORMAL = "NOR",
								INSERT = "INS",
								VISUAL = "VIS",
								["V-LINE"] = "VIS-L",
								["V-BLOCK"] = "VIS-B",
								REPLACE = "REP",
								COMMAND = "CMD",
								TERMINAL = "TRM",
							}
							return map[mode] or mode
						end,
					},
				},
				lualine_b = {
					"location",
					"progress",
				},
				lualine_c = {
					{
						"filename",
						path = 2,
						file_status = true,
						newfile_status = true,
						symbols = {
							modified = "*",
							readonly = "!",
							unnamed = "Unnamed",
							newfile = "+",
						},
					},
				},
				lualine_x = { "filetype" },
				lualine_y = { "branch", "diff" },
				lualine_z = { "diagnostics" },
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = {
					{
						"filename",
						path = 2,
					},
				},
				lualine_x = {},
				lualine_y = {},
				lualine_z = {},
			},
		},
	},
}
