return {
	CmdlineAuto = {
		CmdlineEnter = function(aug)
			return {
				group = aug,
				callback = function()
					vim.opt.cmdheight = 1
				end,
			}
		end,
		CmdlineLeave = function(aug)
			return {
				group = aug,
				callback = function()
					vim.schedule(function()
						if vim.fn.mode() == "n" then
							vim.opt.cmdheight = 0
						end
					end)
				end,
			}
		end,
	},
}
