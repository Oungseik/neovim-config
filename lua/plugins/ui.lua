local error_fg = { highlight = "DiagnosticError", attribute = "fg" }

return {
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("kanagawa")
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
			{ "<leader>ba", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers", silent = true },
			{ "<leader>bl", "<cmd>BufferLineCloseRight<cr>", desc = "Close buffers to the right", silent = true },
			{ "<leader>bh", "<cmd>BufferLineCloseLeft<cr>", desc = "Close buffers to the left", silent = true },
			{ "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Go to previous buffer", silent = true },
			{ "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Go to next buffer", silent = true },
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
}
