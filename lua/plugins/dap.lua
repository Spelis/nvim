local last_cwd = nil

local function load_project_dap()
	local dap = require("dap")

	local cwd = vim.fn.getcwd()
	local cfg_path = cwd .. "/.nvim/debug.lua"

	if vim.fn.filereadable(cfg_path) ~= 1 then
		return
	end

	-- only reload when project changes
	if last_cwd == cwd then
		return
	end

	local ok, data = pcall(dofile, cfg_path)
	if not ok or type(data) ~= "table" then
		vim.notify("Invalid .nvim/debug.lua", vim.log.levels.ERROR)
		return
	end

	-- overwrite ONLY provided filetypes (no global wipe)
	for ft, configs in pairs(data) do
		dap.configurations[ft] = configs
	end

	last_cwd = cwd
end

return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
		},

		keys = {
			{
				"<F5>",
				function()
					load_project_dap()
					require("dap").continue()
				end,
				desc = "Start/Continue Debugging",
			},
			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "Step Over",
			},
			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
			},
			{
				"<F12>",
				function()
					require("dap").step_out()
				end,
			},
		},

		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			load_project_dap()

			dap.adapters.gdb = {
				type = "executable",
				command = "gdb",
				args = { "--interpreter=dap" },
			}

			-- project loader hooks (safe)
			dap.listeners.before.attach.project_loader = function()
				load_project_dap()
			end

			dap.listeners.before.launch.project_loader = function()
				load_project_dap()
			end

			-- UI auto open/close
			dap.listeners.after.event_initialized.dapui = function()
				dapui.open()
			end

			dap.listeners.before.event_terminated.dapui = function()
				dapui.close()
			end

			dap.listeners.before.event_exited.dapui = function()
				dapui.close()
			end
		end,
	},

	{
		"rcarriga/nvim-dap-ui",
		opts = {
			layouts = {
				{
					position = "left",
					size = 40,
					elements = {
						"scopes",
						"breakpoints",
						"stacks",
					},
				},
			},
			controls = {
				enabled = true,
				element = "repl",
				icons = {
					pause = "",
					play = "",
					step_into = "",
					step_over = "",
					step_out = "",
					step_back = "",
					run_last = "",
					terminate = "",
					disconnect = "",
				},
			},
		},

		config = function(_, opts)
			local dapui = require("dapui")
			dapui.setup(opts)
		end,
	},
}
