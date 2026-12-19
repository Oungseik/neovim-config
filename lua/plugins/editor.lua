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
		keys = { "<C-h>", "<C-j>", "<C-k>", "<C-l>" },
	},

	{
		"aaronik/treewalker.nvim",
		keys = {
			{ "<M-n>", "<cmd>Treewalker Down<cr>", desc = "Go to next block", silent = true },
			{ "<M-p>", "<cmd>Treewalker Up<cr>", desc = "Go to previous block", silent = true },
			{ "<M-i>", "<cmd>Treewalker Right<cr>", desc = "Go to inner block", silent = true },
			{ "<M-o>", "<cmd>Treewalker Left<cr>", desc = "Go to outer block", silent = true },
		},
	},
}
