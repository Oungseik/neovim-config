local error_fg = { highlight = "DiagnosticError", attribute = "fg" }

return {
	{ "rebelot/kanagawa.nvim", lazy = false },
	{
		"MeanderingProgrammer/render-markdown.nvim",
		opts = {
			anti_conceal = { enabled = false },
			file_types = { "markdown", "markdown.Avante" },
		},
		ft = { "markdown", "markdown.Avante" },
	},
	{
		"nvim-treesitter/nvim-treesitter",
		name = "nvim-treesitter",
		branch = "main",
		lazy = false,
		priority = 1000,
		config = function()
			-- Install these parsers by default; highlighting can use any available parser.
			require("nvim-treesitter").install({
				"comment",
				"css",
				"gleam",
				"go",
				"haskell",
				"html",
				"htmldjango",
				"hurl",
				"javascript",
				"jsdoc",
				"json",
				"json5",
				"markdown",
				"markdown_inline",
				"rust",
				"sql",
				"superhtml",
				"svelte",
				"toml",
				"tsx",
				"typescript",
				"yaml",
			})

			vim.api.nvim_create_autocmd("FileType", {
				callback = function(event)
					if vim.bo[event.buf].buftype ~= "" then
						return
					end

					if vim.treesitter.get_parser(event.buf) then
						vim.treesitter.start(event.buf)
					end
				end,
			})
		end,
	},

	{ "folke/which-key.nvim", event = "VeryLazy" },

	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		lazy = true,
		event = { "BufNew", "BufEnter" },
		opts = {
			highlights = {
				numbers = { fg = error_fg },
				numbers_selected = { fg = error_fg },
				numbers_visible = { fg = error_fg },
			},
			options = {
				separator_style = "slant",
				diagnostics = "nvim_lsp",
				modified_icon = " ",
				-- Use the number slot to color the marker independently of the filename.
				numbers = function(buf)
					return vim.b[buf.id].deleted_file_path == vim.api.nvim_buf_get_name(buf.id) and "!" or ""
				end,
			},
		},
		keys = {
			{ "<leader>b", "<Nop>", desc = "+Buffer" },
			{ "<leader>ba", ":BufferLineCloseOthers<cr>", desc = "Close All Buffers", silent = true },
			{ "<leader>bl", ":BufferLineCloseRight<cr>", desc = "Close Right Buffers", silent = true },
			{ "<leader>bh", ":BufferLineCloseLeft<cr>", desc = "Close Left Buffers", silent = true },
			{ "<S-h>", ":BufferLineCyclePrev<cr>", desc = "Prev Buffer", silent = true },
			{ "<S-l>", ":BufferLineCycleNext<cr>", desc = "Next Buffer", silent = true },
		},
	},

	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		lazy = true,
		event = "BufNew",
		opts = {
			options = {
				globalstatus = true,
				theme = "auto",

				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			},

			sections = {
				lualine_a = { "mode" },
				lualine_b = {
					{
						function()
							-- Check if 'conform' is available
							local status, conform = pcall(require, "conform")
							if not status then
								return "Conform not installed"
							end

							local formatters, uses_lsp = conform.list_formatters_to_run()
							local names = {}
							for _, formatter in ipairs(formatters) do
								table.insert(names, formatter.name)
							end
							if uses_lsp then
								table.insert(names, "LSP Formatter")
							end
							return #names > 0 and "󰷈 " .. table.concat(names, " ") or ""
						end,
					},
					"lsp_status",
				},
				lualine_c = {
					{
						"diagnostics",
						source = "nvim_lsp",
						symbols = { error = " ", warn = " ", info = " ", hint = "󰝶 " },
					},
				},

				lualine_x = {
					{
						function()
							if not package.loaded["minuet"] then
								return ""
							end
							if #require("minuet.backends.common").current_jobs > 0 then
								return "󰲸 "
							end
							return " "
						end,
						color = { fg = "#7FB4CA" },
					},
				},
				lualine_y = {
					{ "diff", symbols = { added = " ", modified = " ", removed = " " } },
					{ "branch", icon = "" },
				},
				lualine_z = { "location" },
			},
		},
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
