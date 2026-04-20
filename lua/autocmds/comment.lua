return {
	CommentTweaks = {
		FileType = function(aug)
			return {
				group = aug,
				callback = function()
					vim.opt_local.formatoptions:remove({ "c", "r", "o" })
				end,
			}
		end,
	},
}
