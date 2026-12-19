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

vim.keymap.set("n", "x", qf_remove_at_cursor, { buffer = true, silent = true, desc = "Remove list entry" })
vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "") .. "\nsilent! nunmap <buffer> x"

-- Location lists also use the qf filetype, but only the global list clears on close.
local qf_buf = vim.fn.getqflist({ qfbufnr = 0 }).qfbufnr
if vim.api.nvim_get_current_buf() == qf_buf then
	vim.api.nvim_create_autocmd("BufWinLeave", {
		group = vim.api.nvim_create_augroup("quickfix", { clear = false }),
		buffer = qf_buf,
		desc = "Clear quickfix entries when the last quickfix window closes",
		callback = function()
			vim.fn.setqflist({}, "r")
		end,
	})
	vim.b.undo_ftplugin = vim.b.undo_ftplugin .. "\nautocmd! quickfix BufWinLeave <buffer>"
end
