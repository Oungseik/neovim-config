return {
	{
		"stevearc/conform.nvim",
		lazy = true,
		event = "InsertEnter",
		opts = {
			notify_on_error = true,
			timeout_ms = 1000,

			formatters = {
				askama_fmt = {
					command = "askama_fmt",
					args = { "--stdin-filepath", "$FILENAME" },
					stdout = true,
				},

				biome = {
					meta = {
						url = "https://github.com/biomejs/biome",
						description = "A toolchain for web projects, aimed to provide functionalities to maintain them.",
					},
					command = "biome",
					stdin = false,
					stdout = false,
					args = { "check", "--write", "$FILENAME" },
				},

				prisma = {
					meta = {
						url = "https://www.prisma.io/",
						description = "Build, fortify, and grow your application easily with an intuitive data model, type-safety, automated migrations, connection pooling and caching.",
					},
					command = "prisma-fmt",
					args = { "format", "-i", "$FILENAME" },
					stdout = true,
				},

				scheme = {
					meta = {
						url = "https://github.com/raviqqe/schemat",
						description = "Code formatter for Scheme, Lisp, and any S-expressions ",
					},
					command = "schemat",
					stdin = true,
					stdout = true,
				},

				sqruff = {
					prepend_args = { "--parsing-errors" },
				},
			},

			formatters_by_ft = {
				rust = { "rustfmt", lsp_format = "fallback", stop_after_first = true },
				toml = { lsp_format = "fallback", stop_after_first = true },
				lua = { "stylua" },
				python = { "ruff_format" },
				go = { "gofmt" },
				nix = { "nixfmt" },
				hurl = { "hurlfmt" },
				markdown = { "oxfmt" },

				html = { "oxfmt", "biome", "prettier", stop_after_first = true },
				htmldjango = { "askama_fmt", stop_after_first = true },
				css = { "oxfmt", "biome", "prettier", stop_after_first = true },
				json = { "oxfmt", "biome", "prettier", stop_after_first = true },
				jsonc = { "oxfmt", "biome", "prettier", stop_after_first = true },
				javascript = { "oxfmt", "biome", "prettier", stop_after_first = true },
				typescript = { "oxfmt", "biome", "prettier", stop_after_first = true },
				javascriptreact = { "oxfmt", "biome", "prettier", stop_after_first = true },
				typescriptreact = { "oxfmt", "biome", "prettier", stop_after_first = true },
				astro = { "oxfmt", "biome", "prettier", stop_after_first = true },
				svelte = { "oxfmt", "biome", "prettier", stop_after_first = true, timeout_ms = 5000 },

				prisma = { "prisma", lsp_format = true, stop_after_first = true },

				scheme = { "scheme" },
				sql = { "sqruff", stop_after_first = true },
				php = { "php_cs_fixer", stop_after_first = true },
				haskell = { "fourmolu", lsp_format = "fallback", stop_after_first = true },
				-- kdl = { "kdlfmt", lsp_format = "fallback", stop_after_first = true },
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
