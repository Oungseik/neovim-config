return {
	"jellydn/hurl.nvim",
	lazy = true,
	dependencies = {
		"MunifTanjim/nui.nvim",
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
	ft = "hurl",
	opts = {
		env_file = { ".env", "hurl.env" },
		debug = true,
	},
	keys = {
		-- Run API request
		{ "<leader>r", "<Nop>", desc = "+Request" },
		{ "<leader>rr", "<cmd>HurlRunnerAt<cr>", desc = "Run current request" },
		{ "<leader>ra", "<cmd>HurlRunner<cr>", desc = "Run all requests" },
		{ "<leader>rt", "<cmd>HurlRunnerToEntry<cr>", desc = "Run through current request" },
		{ "<leader>re", "<cmd>HurlRunnerToEnd<cr>", desc = "Run from current request to end" },
		{ "<leader>rl", "<cmd>HurlShowLastResponse<cr>", desc = "Show last response" },
		-- Run Hurl request in visual mode
		{ "<leader>h", ":HurlRunner<cr>", desc = "Run selected requests", mode = "v" },
	},
}
