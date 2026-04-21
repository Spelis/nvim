return {
	{
		"saghen/blink.cmp",
		dependencies = { "rafamadriz/friendly-snippets", "LEMON4D3/LuaSnip" },
		branch = "v1",
		event = { "InsertEnter", "FileType", "CmdlineEnter" },
		opts = {
			keymap = { preset = "super-tab" },
			cmdline = {
				keymap = {
					preset = "inherit",
					["<Tab>"] = { "show", "select_next", "fallback" },
					["<S-Tab>"] = { "show", "select_prev", "fallback" },
				},
				completion = {
					menu = {
						auto_show = true,
					},
					ghost_text = { enabled = true, show_with_menu = true },
				},
			},
			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 0 },
				menu = {
					auto_show = true,
					draw = {
						columns = {
							{ "kind_icon", "label", "label_description", gap = 1 },
						},
					},
				},
				ghost_text = { enabled = true, show_with_menu = true },
			},
			-- snippets = { preset = "luasnip" },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = { implementation = "prefer_rust" },
			signature = { enabled = true },
		},
	},
}
