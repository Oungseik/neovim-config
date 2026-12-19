return {
	{
		"saghen/blink.cmp",
		dependencies = {
			"saghen/blink.lib",
			"Kaiser-Yang/blink-cmp-avante",
			"rafamadriz/friendly-snippets",
		},
		build = function()
			require("blink.cmp").build():pwait()
		end,

		---@module 'blink.cmp'
		---@type blink.cmp.Config
		opts = {
			keymap = {
				preset = "default",
				["<C-j>"] = { "select_next", "fallback" },
				["<C-k>"] = { "select_prev", "show_signature", "hide_signature", "fallback" },
			},

			signature = { enabled = true },

			cmdline = {
				completion = { menu = { auto_show = true } },
			},

			appearance = {
				nerd_font_variant = "mono",
			},

			completion = {
				documentation = { auto_show = false },
				ghost_text = { enabled = false },
			},

			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				per_filetype = { AvanteInput = { "avante", "path", "buffer" } },
				providers = {
					avante = { name = "Avante", module = "blink-cmp-avante" },
				},
			},

			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
		opts_extend = { "sources.default" },
	},
	{
		dir = vim.fn.stdpath("config"),
		name = "arktype",
		main = "features.arktype",
		lazy = false,
		dependencies = { "saghen/blink.cmp" },
		opts = {},
	},
}
