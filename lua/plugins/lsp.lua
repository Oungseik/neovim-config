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

			local function workspace_trusted(root)
				return root ~= nil and vim.secure.read(root) == true
			end

			vim.lsp.config("tsrs", {
				cmd = { "tsrs", "--lsp", "-stdio" },
				filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact", "svelte" },
				before_init = function(params, config)
					-- Trust the workspace once. TypeScript resolves mappers per tsconfig.
					params.initializationOptions = vim.tbl_extend("force", config.init_options or {}, {
						runExternalCode = workspace_trusted(config.root_dir),
					})
				end,
			})

			local start_svelte = vim.lsp.config.svelte.cmd
			vim.lsp.config("svelte", {
				cmd = function(dispatchers, config)
					-- Check before launch: nvim-lspconfig prefers the workspace's svelteserver.
					local trusted = workspace_trusted(config.root_dir)
					config.init_options = vim.tbl_extend("force", config.init_options or {}, {
						isTrusted = trusted,
						tsGoContentMapperOptions = { enable = trusted },
					})
					if trusted and type(start_svelte) == "function" then
						return start_svelte(dispatchers, config)
					end
					if vim.fn.executable("svelteserver") == 1 then
						return vim.lsp.rpc.start({ "svelteserver", "--stdio" }, dispatchers)
					end
				end,
			})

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
