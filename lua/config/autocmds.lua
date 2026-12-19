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

vim.api.nvim_create_autocmd("FileType", {
	pattern = "json",
	callback = function()
		vim.bo.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
})

vim.filetype.add({
	extension = { mdx = "markdown" },
})

local function qf_remove_at_cursor()
	local line = vim.fn.line(".")
	local is_loclist = vim.fn.win_gettype() == "loclist"
	local items = is_loclist and vim.fn.getloclist(0) or vim.fn.getqflist()
	if not items[line] then
		return
	end

	table.remove(items, line)
	if is_loclist then
		vim.fn.setloclist(0, items, "r")
	else
		vim.fn.setqflist(items, "r")
	end

	if #items > 0 then
		vim.api.nvim_win_set_cursor(0, { math.min(line, #items), 0 })
	end
end

vim.api.nvim_create_augroup("quickfix", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "quickfix",
	pattern = "qf",
	callback = function()
		vim.keymap.set("n", "x", qf_remove_at_cursor, { buffer = true, silent = true })
	end,
})

vim.api.nvim_create_autocmd("BufWinLeave", {
	group = "quickfix",
	desc = "Clear quickfix entries when the last quickfix window closes",
	callback = function(event)
		local qf_buf = vim.fn.getqflist({ qfbufnr = 0 }).qfbufnr
		if event.buf == qf_buf then
			vim.fn.setqflist({}, "r")
		end
	end,
})
