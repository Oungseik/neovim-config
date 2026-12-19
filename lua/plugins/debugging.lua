local layouts = require("debugging.layouts")
local configurations = require("debugging.configurations")
local adapters = require("debugging.adapters")
local ui = require("debugging.ui")

return {
	{
		"rcarriga/nvim-dap-ui",
		lazy = true,
		opts = {
			layouts = layouts,
		},
	},
	{
		"leoluz/nvim-dap-go",
		lazy = true,
		ft = "go",
	},
	{
		"mfussenegger/nvim-dap",
		lazy = true,
		dependencies = {
			"nvim-neotest/nvim-nio",
			"mfussenegger/nvim-dap-python",
			{ "theHamsta/nvim-dap-virtual-text", opts = { virt_text_pos = "eol" } },
		},

		init = function()
			vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DapBreakpoint" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "", texthl = "DapBreakpointCondition" })
			vim.fn.sign_define("DapBreakpointRejected", { text = "◆", texthl = "DapBreakpointRejected" })
			vim.fn.sign_define("DapStopped", { text = "", texthl = "DapStopped" })
		end,

		config = function()
			local dap = require("dap")

			dap.set_log_level("TRACE")

			dap.adapters = adapters
			dap.configurations = configurations

			require("dap-go").setup({})
			require("dap-python").setup("python3.14")

			-- breakpoint config
			-- dap.defaults.php.exception_breakpoints = { "Notice", "Warning", "Error", "Exception" }

			dap.listeners.before.attach.dapui_config = ui.open
			dap.listeners.before.launch.dapui_config = ui.open
			dap.listeners.before.event_terminated.dapui_config = ui.close
			dap.listeners.before.event_exited.dapui_config = ui.close
		end,

		keys = {
			{ "<leader>d", "<Nop>", desc = "+Debugger" },
			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Toggle breakpoint",
			},
			{
				"<leader>dc",
				function()
					require("dap").continue()
				end,
				desc = "Start or continue debugging",
			},
			{
				"<leader>dt",
				function()
					require("dap").terminate()
				end,
				desc = "Terminate debug session",
			},
			{
				"<leader>dB",
				function()
					require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
				end,
				desc = "Set conditional breakpoint",
			},
			{ "<leader>du", ui.toggle, desc = "Toggle debugger UI" },
			{ "<leader>dR", ui.reset, desc = "Reset debugger layout" },
			{
				"<leader>dl",
				function()
					require("dapui").float_element("scopes", { enter = true })
				end,
				desc = "Show local variables",
			},
			{
				"<leader>de",
				function()
					require("dapui").float_element("watches", { enter = true })
				end,
				desc = "Show watches",
			},
			{
				"<leader>dL",
				function()
					require("dapui").float_element("breakpoints", { enter = true })
				end,
				desc = "Show breakpoints",
			},
			{
				"<leader>ds",
				function()
					require("dapui").float_element("stacks", { enter = true })
				end,
				desc = "Show call stacks",
			},
		},
	},
}
