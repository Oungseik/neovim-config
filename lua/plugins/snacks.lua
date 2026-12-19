local pick_window = {
	["<C-o>"] = { { "pick_win", "jump" }, mode = { "n", "i" } },
}

local function open_projects()
	Snacks.picker.projects()
end

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		-- An empty table enables a Snacks module with its defaults.
		bigfile = {},
		explorer = {},
		image = {},
		input = {},
		notifier = {},
		quickfile = {},
		scope = {},
		words = {},

		dashboard = {
			config = function(opts)
				table.insert(opts.preset.keys, 1, {
					icon = " ",
					key = "p",
					desc = "Projects",
					action = open_projects,
				})
			end,
		},
		terminal = { win = { position = "float", border = "rounded" } },
		picker = {
			win = { input = { keys = pick_window } },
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
					win = { list = { keys = pick_window } },
				},
			},
		},
		statuscolumn = {
			left = { "sign" },
			right = { "git", "fold" },
			folds = { open = true },
			refresh = 200,
		},
	},

	-- stylua: ignore
	keys = {
		{ "<leader>c", function() Snacks.bufdelete() end, desc = "Close buffer" },
		{ "<leader>p", open_projects, desc = "Select project" },
		{ "<M-3>", function() Snacks.terminal.toggle() end, mode = { "n", "i", "t" }, desc = "Toggle terminal" },
		{ "<leader>e", function() Snacks.explorer.open({ hidden = true, ignored = true }) end, desc = "Open file explorer" },
		{ "<leader>f", function() Snacks.picker.files() end, desc = "Find files" },
		{ "<leader>;", function() Snacks.dashboard() end, desc = "Open dashboard" },

		{ "<leader>s", "<Nop>", desc = "+Search" },
		{ "<leader>sb", function() Snacks.picker.buffers() end, desc = "Find buffers" },
		{ "<leader>sc", function() Snacks.picker.commands() end, desc = "Find commands" },
		{ "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Find diagnostics" },
		{ "<leader>sr", function() Snacks.picker.recent() end, desc = "Find recent files" },
		{ "<leader>sg", function() Snacks.picker.git_status() end, desc = "Search Git status" },
		{ "<leader>st", function() Snacks.picker.grep() end, desc = "Search text" },
		{ "<leader>sq", function() Snacks.picker.qflist() end, desc = "Search quickfix list" },

		{ "<leader>lR", function() Snacks.picker.lsp_references() end, desc = "Find references" },
		{ "<leader>li", function() Snacks.picker.lsp_implementations() end, desc = "Find implementations" },
	},
}
