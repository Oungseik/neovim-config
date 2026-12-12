return {
	{
		"olimorris/codecompanion.nvim",
		version = "*",
		cmd = { "CodeCompanion", "CodeCompanionChat" },
		keys = {
			{ "<leader>a", "<Nop>", desc = "AI", mode = { "v", "n" } },
			{ "<leader>at", "<cmd>CodeCompanionChat Toggle<cr>", desc = "Toggle AI chat" },
			{ "<leader>an", "<cmd>CodeCompanionChat<cr>", desc = "New AI chat" },
			{ "<leader>as", "<cmd>CodeCompanionChat Add<cr>", desc = "Ask about selection", mode = "x" },
			{ "<leader>ae", ":CodeCompanion /edit<cr>", desc = "Edit selection with AI", mode = "x" },
		},
		dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
		opts = {
			adapters = {
				http = {
					qwen_makora = function()
						return require("codecompanion.adapters").extend("openrouter", {
							schema = {
								model = { default = "qwen/qwen4-35b-a3b" },
								provider = { default = { only = { "makora/fp4" } } },
								-- Apply low effort even before OpenRouter's model list loads.
								["reasoning.effort"] = { default = "low", enabled = true },
							},
						})
					end,
				},
			},
			prompt_library = {
				["Edit selection"] = {
					interaction = "inline",
					opts = {
						alias = "edit",
						adapter = { name = "qwen_makora" },
						modes = { "v" },
						placement = "replace",
						user_prompt = true,
					},
					prompts = {},
				},
			},
			interactions = {
				chat = {
					adapter = "opencode",
					slash_commands = { resume = { keymaps = { modes = { n = "gh" } } } },
				},
			},
			display = {
				diff = { enabled = false },
				chat = {
					start_in_insert_mode = true,
					window = { layout = "vertical", position = "right", width = 0.5 },
				},
			},
		},
	},
	{
		dir = vim.fn.stdpath("config"),
		name = "ai_history",
		dependencies = { "olimorris/codecompanion.nvim" },
		keys = {
			{
				"<leader>ah",
				function()
					require("ai_history").open()
				end,
				desc = "AI chat history",
			},
		},
	},
}
