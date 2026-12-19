return {
	{
		"lewis6991/gitsigns.nvim",
		lazy = true,
		name = "gitsigns",
		event = "BufEnter",
		opts = {
			trouble = false,
			current_line_blame = false,
			signs = {
				delete = { text = "" },
				topdelete = { text = "" },
			},
		},
		keys = {
			{ "<leader>g", "<Nop>", desc = "+Git" },
			{ "<leader>gj", "<cmd>Gitsigns nav_hunk next<cr>", desc = "Go to next hunk", silent = true },
			{ "<leader>gk", "<cmd>Gitsigns nav_hunk prev<cr>", desc = "Go to previous hunk", silent = true },
			{ "<leader>gl", "<cmd>Gitsigns blame_line<cr>", desc = "Show line blame", silent = true },
			{ "<leader>gL", "<cmd>Gitsigns blame_line full=true<cr>", desc = "Show full line blame", silent = true },
			{ "<leader>gP", "<cmd>Gitsigns preview_hunk<cr>", desc = "Preview hunk", silent = true },
			{ "<leader>gr", ":Gitsigns reset_hunk<cr>", desc = "Reset hunk", silent = true },
			{ "<leader>gR", "<cmd>Gitsigns reset_buffer<cr>", desc = "Reset buffer", silent = true },
			{ "<leader>gs", ":Gitsigns stage_hunk<cr>", desc = "Stage hunk", silent = true },
			{ "<leader>gS", "<cmd>Gitsigns stage_buffer<cr>", desc = "Stage buffer", silent = true },
			{ "<leader>gu", "<cmd>Gitsigns undo_stage_hunk<cr>", desc = "Unstage hunk", silent = true },
		},
	},
	{
		"esmuellert/codediff.nvim",
		version = "^4",
		cmd = "CodeDiff",
		opts = {
			explorer = { width = 32, view_mode = "list" },
			keymaps = {
				conflict = { accept_both = { "<leader>cb", "<leader>ca" } },
			},
		},
		keys = {
			{ "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Open CodeDiff" },
		},
	},
	{
		"akinsho/git-conflict.nvim",
		version = "*",
		event = "BufEnter",
		config = true,
		keys = {
			{
				"<leader>ga",
				function()
					local result =
						vim.system({ "git", "--literal-pathspecs", "add", "--", vim.api.nvim_buf_get_name(0) }):wait()
					if result.code ~= 0 then
						vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
					end
				end,
				desc = "Stage current file",
			},
			{ "<leader>gn", "<cmd>GitConflictNextConflict<cr>", desc = "Go to next conflict", silent = true },
			{ "<leader>gp", "<cmd>GitConflictPrevConflict<cr>", desc = "Go to previous conflict", silent = true },
			{ "<leader>gq", "<cmd>GitConflictListQf<cr>", desc = "List conflicts in quickfix", silent = true },
		},
	},
	{
		"NeogitOrg/neogit",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"esmuellert/codediff.nvim",
		},
		opts = { diff_viewer = "codediff" },
		keys = {
			{ "<leader>gg", "<cmd>Neogit<cr>", desc = "Open Neogit", silent = true },
		},
	},
}
