local chat_model = "gpt-6.3-astra"

return {
	"avante-corp/avante.nvim",
	branch = "main",
	version = false,
	event = "VeryLazy",
	-- A clean Rust build can exceed lazy.nvim's shell command timeout.
	build = ":AvanteBuild source=true",
	dependencies = {
		"MunifTanjim/nui.nvim",
		{ "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
	},
	keys = {
		{ "<leader>a", "<Nop>", desc = "AI", mode = { "n", "x" } },
		{ "<leader>am", "<cmd>AvanteSwitchProvider<cr>", desc = "Switch AI provider" },
		{ "<leader>aM", "<cmd>AvanteModels<cr>", desc = "Select AI model" },
		{ "<leader>as", "<Plug>(AvanteAsk)", desc = "Ask about selection", mode = "x" },
	},
	opts = {
		provider = "chatgpt",
		providers = {
			chatgpt = {
				__inherited_from = "openai",
				auth_type = "subscription",
				model = chat_model,
				extra_request_body = { reasoning_effort = "high" },
				-- The bundled ChatGPT catalog predates Astra 6.3.
				list_models = function()
					local models = require("avante.libs.rig_client").chatgpt_models()
					if not vim.iter(models):any(function(model)
						return model.id == chat_model
					end) then
						table.insert(models, { id = chat_model, name = "chatgpt/" .. chat_model })
					end
					return models
				end,
			},
			chatgpt_xhigh = {
				__inherited_from = "chatgpt",
				auth_type = "subscription",
				model = chat_model,
				extra_request_body = { reasoning_effort = "xhigh" },
			},
			qwen_makora = {
				__inherited_from = "openrouter",
				model = "qwen/qwen4-35b-a3b",
				list_models = {}, -- Keep Makora routing specific to this model.
				extra_request_body = {
					provider = { only = { "makora/fp4" } },
					reasoning = { effort = "low" },
				},
			},
		},
		behaviour = {
			auto_approve_tool_permissions = false,
			auto_suggestions = false, -- Minuet handles insert-mode completions.
		},
		selection = { hint_display = "none" },
		selector = { provider = "snacks" },
		windows = { position = "right", width = 50 },
	},
	config = function(_, opts)
		-- An empty option merges with the defaults. Clear them before Avante restores saved providers.
		require("avante.config")._defaults.acp_providers = {}
		require("avante").setup(opts)

		-- AvanteEdit has no separate provider setting. Route just this request
		-- so editing never changes the active chat or its saved model.
		local llm = require("avante.llm")
		local stream = llm.stream
		llm.stream = function(request)
			if request.mode == "editing" and not request.provider then
				request.provider = require("avante.providers").qwen_makora
			end
			return stream(request)
		end

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "AvanteInput", "markdown.Avante" },
			callback = function(event)
				vim.keymap.set("n", "ga", "<cmd>AvanteModels<cr>", { buffer = event.buf, desc = "Select AI model" })
				vim.keymap.set("n", "gh", "<Plug>(AvanteSelectHistory)", { buffer = event.buf, desc = "Chat history" })
			end,
		})
	end,
}
