local function node_file()
	return {
		name = "Launch file",
		type = "pwa-node",
		request = "launch",
		runtimeExecutable = "node",
		program = "${file}",
		cwd = "${workspaceFolder}",
	}
end

local function npm_dev_server(framework)
	return {
		name = framework .. ": debug server-side",
		type = "pwa-node",
		request = "launch",
		skipFiles = { "<node_internals>/**" },
		cwd = "${workspaceFolder}",
		runtimeExecutable = "npm",
		runtimeArgs = { "run-script", "dev" },
	}
end

return {
	rust = {
		{
			name = "Launch",
			type = "rust-gdb",
			request = "launch",
			program = function()
				return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
			end,
			-- https://github.com/mfussenegger/nvim-dap/wiki/Debug-Adapter-installation
			cwd = "${workspaceFolder}",
			stopAtBeginningOfMainSubprogram = false,
		},
		{
			name = "Select and attach to process",
			type = "rust-gdb",
			request = "attach",
			program = function()
				return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
			end,
			pid = function()
				local name = vim.fn.input("Executable name (filter): ")
				return require("dap.utils").pick_process({ filter = name })
			end,
			cwd = "${workspaceFolder}",
		},
	},

	javascript = { node_file() },

	typescript = {
		npm_dev_server("SvelteKit"),
		npm_dev_server("Next.js"),
		node_file(),
	},

	typescriptreact = { npm_dev_server("Next.js") },
	svelte = { npm_dev_server("SvelteKit") },

	python = {
		{
			name = "Launch python file",
			type = "python",
			request = "launch",
			program = "${file}",
			console = "integratedTerminal",
		},
	},
}
