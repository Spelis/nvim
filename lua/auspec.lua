local M = {}

function M.setup(spec)
	for group_name, group_spec in pairs(spec) do
		local aug = vim.api.nvim_create_augroup(group_name, {})

		-- register shit
		for event, builder in pairs(group_spec) do
			if type(event) == "string" and type(builder) == "function" then
				local opts = builder(aug)

				vim.api.nvim_create_autocmd(event, opts)
			end
		end
	end
end

return M
