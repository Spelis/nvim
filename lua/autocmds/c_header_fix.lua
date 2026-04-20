return {
	HeaderCFix = {
		BufRead = function(aug)
			return {
				group = aug,
				pattern = "*.h",
				command = "set filetype=c",
			}
		end,

		BufNewFile = function(aug)
			return {
				group = aug,
				pattern = "*.h",
				command = "set filetype=c",
			}
		end,
	},
}
