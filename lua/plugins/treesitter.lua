return {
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
}
