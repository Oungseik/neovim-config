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
			{ "<leader>gj", ":Gitsigns nav_hunk next<cr>", desc = "Next Hunk", silent = true },
			{ "<leader>gk", ":Gitsigns nav_hunk prev<cr>", desc = "Prev Hunk", silent = true },
			{ "<leader>gl", ":Gitsigns blame_line<cr>", desc = "Blame", silent = true },
			{ "<leader>gL", ":Gitsigns blame_line full=true<cr>", desc = "Blame (full)", silent = true },
			{ "<leader>gP", ":Gitsigns preview_hunk<cr>", desc = "Preview", silent = true },
			{ "<leader>gr", ":Gitsigns reset_hunk<cr>", desc = "Reset Hunk", silent = true },
			{ "<leader>gR", ":Gitsigns reset_buffer<cr>", desc = "Reset Buffer", silent = true },
			{ "<leader>gs", ":Gitsigns stage_hunk<cr>", desc = "Stage Hunk", silent = true },
			{ "<leader>gS", ":Gitsigns stage_buffer<cr>", desc = "Stage Buffer", silent = true },
			{ "<leader>gu", ":Gitsigns undo_stage_hunk<cr>", desc = "Unstage Hunk", silent = true },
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
				desc = "Git add the buffer",
			},
			{ "<leader>gn", ":GitConflictNextConflict<cr>", desc = "Next Conflict", silent = true },
			{ "<leader>gp", ":GitConflictPrevConflict<cr>", desc = "Prev Conflict", silent = true },
			{ "<leader>gq", ":GitConflictListQf<cr>", desc = "Conflicts Quickfix", silent = true },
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
			{ "<leader>gg", ":Neogit<cr>", desc = "Neogit", silent = true },
		},
	},
}
