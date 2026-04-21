local M = {}

local uv = vim.loop

function M.setup(spec)
	for group_name, group_spec in pairs(spec) do
		local aug = vim.api.nvim_create_augroup(group_name, { clear = true })

		for event, builder in pairs(group_spec) do
			if type(event) == "string" and type(builder) == "function" then
				local ok, opts = pcall(builder, aug)

				if not ok then
					vim.notify(("Builder error in %s:%s -> %s"):format(group_name, event, opts), vim.log.levels.ERROR)
				elseif type(opts) ~= "table" then
					vim.notify(
						("Invalid opts from %s:%s (expected table)"):format(group_name, event),
						vim.log.levels.WARN
					)
				else
					opts.group = opts.group or aug
					vim.api.nvim_create_autocmd(event, opts)
				end
			end
		end
	end
end

function M.load_dir_modules(dir)
	local base = "lua/" .. dir:gsub("%.", "/")
	local paths = vim.api.nvim_get_runtime_file(base, true)

	local combined = {}

	for _, path in ipairs(paths) do
		local handle = uv.fs_scandir(path)
		if handle then
			while true do
				local name, ftype = uv.fs_scandir_next(handle)
				if not name then
					break
				end

				if ftype == "file" and name:sub(-4) == ".lua" then
					local modname = dir .. "." .. name:gsub("%.lua$", "")

					local ok, mod = pcall(require, modname)

					if not ok then
						vim.notify(("Error loading %s: %s"):format(modname, mod), vim.log.levels.ERROR)
					elseif type(mod) ~= "table" then
						vim.notify(("Module %s did not return a table"):format(modname), vim.log.levels.WARN)
					else
						for group, spec in pairs(mod) do
							combined[group] = vim.tbl_extend("force", combined[group] or {}, spec)
						end
					end
				end
			end
		end
	end

	M.setup(combined)
end

return M
