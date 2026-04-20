return {
	{
		"nvim-mini/mini.statusline",
		lazy = true,
		event = "UIEnter",
		config = function()
			local statusline = require("mini.statusline")
			statusline.setup()

			-- Mode mapping
			local mode_map = {
				Normal = "NOR",
				Insert = "INS",
				Visual = "VIS",
				["V-Line"] = "VIS-L",
				["V-Block"] = "VIS-B",
				Replace = "REP",
				Command = "CMD",
				Terminal = "TRM",
			}

			local function mode()
				local m, hl = statusline.section_mode({})
				return mode_map[m] or m, hl
			end

			local function location()
				return "%l:%c"
			end

			local function filename()
				local name = vim.fn.expand("%:p") -- full path
				if name == "" then
					return "Unnamed"
				end

				-- shorten to relative path
				name = vim.fn.fnamemodify(name, ":~:.")

				-- flags
				if vim.bo.modified then
					name = name .. "*"
				end
				if vim.bo.readonly then
					name = name .. "!"
				end
				if vim.fn.expand("%") == "" then
					name = name .. "+"
				end

				return name
			end

			local function filetype()
				return vim.bo.filetype ~= "" and vim.bo.filetype or ""
			end

			statusline.setup({
				content = {
					active = function()
						-- return table.concat({
						-- 	mode(),
						-- 	" | ",
						-- 	location(),
						-- 	" | ",
						-- 	filename(),
						-- 	"%=",
						-- 	filetype(),
						-- })

						local mode_str, mode_hl = mode()
						return MiniStatusline.combine_groups({
							{ hl = mode_hl, strings = { mode_str } },
							{ hl = "MiniStatuslineDevinfo", strings = { location() } },
							"%<",
							{ hl = "MiniStatuslineFilename", strings = { filename() } },
							"%=",
							{ hl = mode_hl, strings = { filetype() } },
						})
					end,
					inactive = function()
						return filename()
					end,
				},
			})
		end,
	},
}
