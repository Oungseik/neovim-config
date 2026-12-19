return {
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		priority = 1000,
		opts = {},
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.diagnostic.config({
				virtual_text = false,
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "",
						[vim.diagnostic.severity.WARN] = "",
						[vim.diagnostic.severity.HINT] = "󰌵",
						[vim.diagnostic.severity.INFO] = "",
					},
				},
			})

			vim.lsp.config.lua_ls = {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = {
							globals = { "vim", "require" },
						},
						workspace = {
							library = vim.api.nvim_get_runtime_file("", true),
						},
						telemetry = { enable = false },
					},
				},
			}

			vim.lsp.config.tsrs = {
				cmd = { "tsrs", "--lsp", "-stdio" },
				filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact", "svelte" },
				root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
				before_init = function(params, config)
					local root = config.root_dir
					if not root then
						return
					end
					local mapper = root and vim.fs.root(root, "node_modules/@sveltejs/ts-content-mapper")
					-- Content mappers run project code. Ask for trust once per workspace.
					if mapper and vim.secure.read(root) then
						params.initializationOptions = { runExternalCode = true }
					end
				end,
			}

			vim.lsp.config("svelte", {
				init_options = {
					tsGoContentMapperOptions = { enable = true },
				},
			})

			vim.lsp.config.intelephense = {
				settings = {
					intelephense = {
						stubs = {
							"*",
							"php",
							"bcmath",
							"bz2",
							"calendar",
							"Core",
							"curl",
							"zip",
							"zlib",
							"wordpress",
							"woocommerce",
							"acf-pro",
							"wordpress-globals",
							"wp-cli",
							"genesis",
							"polylang",
						},
						environment = {
							-- Intelephense may miss WooCommerce and Composer stubs outside the workspace.
							includePaths = {
								"/home/oung/Desktop/lampp/htdocs/bookogsend-store/wp-content/plugins/woocommerce",
								"/home/oung/.composer/vendor/php-stubs/",
							},
						},
						files = {
							maxSize = 5000000,
						},
					},
				},
			}

			vim.lsp.enable({
				"lua_ls",
				"svelte",
				"cssls",
				"tsrs",
				"oxlint",
				"prismals",
				"jsonls",
				"nixd",
				"gopls",
				"tombi",
				"ruff",
				"ty",
				"markdown_oxide",
				"yamlls",
				"intelephense",
			})
		end,
	},
	{
		"mrcjkb/haskell-tools.nvim",
		version = "^11",
		lazy = false,
	},
	{
		"mrcjkb/rustaceanvim",
		version = "9.2.2",
		lazy = false, -- Rustaceanvim handles its own lazy loading.
	},
	{
		"Bekaboo/dropbar.nvim",
		event = "BufNew",
		opts = {},
		keys = {
			{
				"<leader>lp",
				function()
					require("dropbar.api").pick()
				end,
				desc = "Pick symbols in winbar",
			},
		},
	},
}
