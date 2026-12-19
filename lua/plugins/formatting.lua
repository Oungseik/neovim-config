local web_formatters = { "oxfmt", "biome", "prettier", stop_after_first = true }

return {
	{
		"stevearc/conform.nvim",
		lazy = true,
		event = "InsertEnter",
		opts = {
			formatters = {
				askama_fmt = {
					command = "askama_fmt",
					args = { "--stdin-filepath", "$FILENAME" },
				},
				biome = {
					command = "biome",
					stdin = false,
					args = { "check", "--write", "$FILENAME" },
				},
				prisma = {
					command = "prisma-fmt",
					args = { "format", "-i", "$FILENAME" },
				},
				scheme = { command = "schemat" },
				sqruff = { prepend_args = { "--parsing-errors" } },
			},

			formatters_by_ft = {
				rust = { "rustfmt", lsp_format = "fallback" },
				toml = { lsp_format = "fallback" },
				lua = { "stylua" },
				python = { "ruff_format" },
				go = { "gofmt" },
				nix = { "nixfmt" },
				hurl = { "hurlfmt" },
				markdown = { "oxfmt" },
				htmldjango = { "askama_fmt" },

				html = web_formatters,
				css = web_formatters,
				json = web_formatters,
				jsonc = web_formatters,
				javascript = web_formatters,
				typescript = web_formatters,
				javascriptreact = web_formatters,
				typescriptreact = web_formatters,
				astro = web_formatters,
				svelte = vim.tbl_extend("force", web_formatters, { timeout_ms = 5000 }),

				prisma = { "prisma", lsp_format = "fallback" },
				scheme = { "scheme" },
				sql = { "sqruff" },
				php = { "php_cs_fixer" },
				haskell = { "fourmolu", lsp_format = "fallback" },
			},
		},
		keys = {
			{
				"<leader>lf",
				function()
					require("conform").format()
				end,
				desc = "Format buffer",
				silent = true,
			},
			-- { "<leader>lfj", ":%!jq . <cr>", desc = "Format json", silent = false, mode = "v" },
		},
	},
}
