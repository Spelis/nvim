return {
	AutoFormat = {
		BufWritePre = function(aug)
			return {
				group = aug,
				callback = function()
					vim.lsp.buf.format({ async = false })
				end,
			}
		end,
	},
}
