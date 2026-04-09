return {
	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			"saadparwaiz1/cmp_luasnip",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-calc",
			"onsails/lspkind.nvim",
		},
		config = function()
			local cmp = require("cmp")
			local lspkind = require("lspkind")
			cmp.setup({
				mapping = cmp.mapping.preset.insert({
					["<C-e>"] = cmp.mapping.abort(),
					["<Tab>"] = cmp.mapping.confirm({ select = true }),
				}),
				sources = { { name = "nvim_lsp" }, { name = "path" }, { name = "buffer" }, { name = "calc" } },
				window = {
					completion = cmp.config.window.bordered({ border = "none" }),
					documentation = cmp.config.window.bordered({ border = "none" }),
				},
				preselect = cmp.PreselectMode.Item,
				completion = { completeopt = "menu,menuone,noinsert" },
				formatting = {
					fields = { "icon", "abbr", "menu", "kind" },
					format = function(entry, vim_item)
						local lspkind = require("lspkind")
						local kind = lspkind.cmp_format({ mode = "symbol_text", maxwidth = 50 })(entry, vim_item)
						kind.icon = " " .. (kind.icon or "") .. "  "
						kind.kind = "   (" .. (kind.kind or "") .. ")"

						return kind
					end,
				},
			})
		end,
	},
}
