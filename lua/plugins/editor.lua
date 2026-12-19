return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		opts = {
			anti_conceal = { enabled = false },
			file_types = { "markdown", "markdown.Avante" },
		},
		ft = { "markdown", "markdown.Avante" },
	},

	{
		"christoomey/vim-tmux-navigator",
		event = "BufEnter",
		cmd = {
			"TmuxNavigateLeft",
			"TmuxNavigateDown",
			"TmuxNavigateUp",
			"TmuxNavigateRight",
			"TmuxNavigatePrevious",
			"TmuxNavigatorProcessList",
		},
		keys = { "<c-h>", "<c-j>", "<c-k>", "<c-l>" },
	},

	{
		"aaronik/treewalker.nvim",
		keys = {
			{ "<M-n>", ":Treewalker Down<cr>", desc = "Next block", silent = true },
			{ "<M-p>", ":Treewalker Up<cr>", desc = "Previous block", silent = true },
			{ "<M-i>", ":Treewalker Right<cr>", desc = "Inner block", silent = true },
			{ "<M-o>", ":Treewalker Left<cr>", desc = "Outer block", silent = true },
		},
	},
}
