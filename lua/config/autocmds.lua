vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
	callback = function(event)
		if vim.bo[event.buf].buftype ~= "" then
			return
		end
		local ok, parser = pcall(vim.treesitter.get_parser, event.buf)
		local has_folds = ok and parser and vim.treesitter.query.get(parser:lang(), "folds")
		vim.wo.foldmethod = has_folds and "expr" or "indent"
	end,
})

vim.filetype.add({
	extension = { mdx = "markdown" },
})
