return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			config = function(opts)
				table.insert(opts.preset.keys, 1, {
					icon = " ",
					key = "p",
					desc = "Projects",
					action = ":lua Snacks.picker.projects()",
				})
			end,
		},
		explorer = { enabled = true },
		indent = { enabled = false },
		image = { enabled = true },
		input = { enabled = true },
		terminal = { win = { position = "float", border = "rounded" } },
		picker = {
			enabled = true,
			win = { input = { keys = { ["<C-o>"] = { "<C-o>", { "pick_win", "jump" }, mode = { "n", "i" } } } } },
			sources = {
				projects = {
					confirm = { "tcd", "picker_explorer" },
					on_show = function(picker)
						-- Hide Snacks' Git root marker in the project list.
						vim.fn.matchadd("Conceal", [[^\s*\zs⋮]], 10, -1, { window = picker.list.win.win })
					end,
				},
				explorer = {
					auto_close = true,
					layout = { preset = "vertical", layout = { position = "float" } },
					win = {
						list = {
							keys = { ["<C-o>"] = { "<C-o>", { "pick_win", "jump" }, mode = { "n", "i" } } },
						},
					},
				},
			},
		},
		notifier = { enabled = true },
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = false },
		statuscolumn = {
			enabled = true,
			left = { "sign" }, -- priority of signs on the left (high to low)
			right = { "git", "fold" }, -- priority of signs on the right (high to low)
			folds = {
				open = true, -- show open fold icons
				git_hl = false, -- use Git Signs hl for fold icons
			},
			git = {
				-- patterns to match Git signs
				patterns = { "GitSign", "MiniDiffSign" },
			},
			refresh = 200, -- refresh at most every 50ms
		},
		words = { enabled = true },
	},

	keys = {
		{ "<leader>c", function() Snacks.bufdelete() end, desc = "Close buffer" },
		{ "<leader>p", function() Snacks.picker.projects() end, desc = "Select project" },
		{ "<M-3>", function() Snacks.terminal.toggle() end, mode = { "n", "i", "t" }, desc = "Toggle terminal" },
		{
			"<leader>e",
			function()
				Snacks.explorer.open({
					-- layout = { layout = { position = "right" } },
					hidden = true,
					ignored = true,
					layout = { preset = "vertical", layout = { position = "float" } },
				})
			end,
			desc = "Open file explorer",
			mode = "n",
		},
		{
			"<leader>f",
			function()
				Snacks.picker.files()
			end,
			desc = "Find files",
			mode = "n",
		},
		{
			"<leader>;",
			function()
				Snacks.dashboard()
			end,
			desc = "Open dashboard",
			mode = "n",
		},

		{
			"<leader>s",
			"<Nop>",
			desc = "+Search",
			mode = "n",
		},
		{
			"<leader>sb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Find buffers",
			mode = "n",
		},
		{
			"<leader>bs",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Find buffers",
			mode = "n",
		},
		{
			"<leader>sc",
			function()
				Snacks.picker.commands()
			end,
			desc = "Find commands",
			mode = "n",
		},
		{
			"<leader>sd",
			function()
				Snacks.picker.diagnostics()
			end,
			desc = "Find diagnostics",
			mode = "n",
		},
		{
			"<leader>sf",
			function()
				Snacks.picker.files()
			end,
			desc = "Find files",
			mode = "n",
		},
		{
			"<leader>sr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Find recent files",
			mode = "n",
		},
		{
			"<leader>lR",
			function()
				Snacks.picker.lsp_references()
			end,
			desc = "Find references",
			mode = "n",
		},
		{
			"<leader>li",
			function()
				Snacks.picker.lsp_implementations()
			end,
			desc = "Find implementations",
			mode = "n",
		},
		{
			"<leader>sg",
			function()
				Snacks.picker.git_status()
			end,
			desc = "Search Git status",
			mode = "n",
		},
		{
			"<leader>st",
			function()
				Snacks.picker.grep()
			end,
			desc = "Search text",
			mode = "n",
		},
		{
			"<leader>sq",
			function()
				Snacks.picker.qflist()
			end,
			desc = "Search quickfix list",
			mode = "n",
		},
	},
}
