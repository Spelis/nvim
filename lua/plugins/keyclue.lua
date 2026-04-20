return {
	{
		"nvim-mini/mini.clue",
		lazy = false,
		config = function()
			local clue = require("mini.clue")

			clue.setup({
				window = {
					config = {
						anchor = "SE",
					},
					delay = 100,
				},

				triggers = {
					-- Leader
					{ mode = "n", keys = "<Leader>" },
					{ mode = "x", keys = "<Leader>" },

					-- Built-in triggers you actually use
					{ mode = "n", keys = "<C-w>" }, -- window commands
					{ mode = "n", keys = "g" },
					{ mode = "n", keys = "z" },
				},

				clues = {
					-- Built-in clue generators (this is the part which-key hides from you)
					clue.gen_clues.builtin_completion(),
					clue.gen_clues.g(),
					clue.gen_clues.marks(),
					clue.gen_clues.registers(),
					clue.gen_clues.windows(),
					clue.gen_clues.z(),

					-- Your custom group
					{ mode = "n", keys = "<Leader>f", desc = "+find" },
				},
			})
		end,
	},
}
