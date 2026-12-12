local error_fg = { highlight = "DiagnosticError", attribute = "fg" }

return {
	"deleted_file",
	virtual = true,
	main = "deleted_file",
	lazy = false,
	opts = {},
	dependencies = { { "j-hui/fidget.nvim", optional = true } },
	specs = {
		{
			"akinsho/bufferline.nvim",
			optional = true,
			event = "BufEnter",
			opts = {
				highlights = {
					numbers = { fg = error_fg },
					numbers_selected = { fg = error_fg },
					numbers_visible = { fg = error_fg },
				},
				options = {
					-- The number slot can color the marker independently of the filename.
					numbers = function(buf)
						if vim.b[buf.id].deleted_file_path == vim.api.nvim_buf_get_name(buf.id) then
							return "!"
						end
						return ""
					end,
				},
			},
		},
	},
}
