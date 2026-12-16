local group = vim.api.nvim_create_augroup("deleted_file", { clear = true })

local function clear_deleted(bufnr, path)
	if vim.b[bufnr].deleted_file_path == path then
		vim.b[bufnr].deleted_file_path = nil
		vim.cmd.redrawtabline()
	end
end

vim.api.nvim_create_autocmd("FileChangedShell", {
	group = group,
	callback = function(event)
		if vim.v.fcs_reason ~= "deleted" then
			vim.v.fcs_choice = "ask"
			return clear_deleted(event.buf, event.match)
		end

		if vim.b[event.buf].deleted_file_path ~= event.match then
			vim.b[event.buf].deleted_file_path = event.match
			vim.cmd.redrawtabline()
			local path = vim.fn.strtrans(vim.fn.fnamemodify(event.match, ":~:."))
			vim.notify(path .. " was deleted from disk. Buffer kept open.", vim.log.levels.WARN)
		end
	end,
})

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
	group = group,
	callback = function(event)
		clear_deleted(event.buf, event.match)
	end,
})

local function check_files()
	if vim.fn.mode() == "c" then
		return
	end
	vim.cmd.checktime()

	-- :checktime skips hidden buffers. Check for deletions without reloading other files.
	for _, buf in ipairs(vim.fn.getbufinfo({ bufloaded = 1, buflisted = 1 })) do
		if buf.hidden == 1 and buf.name ~= "" and vim.bo[buf.bufnr].buftype == "" then
			local stat, _, err = vim.uv.fs_stat(buf.name)
			if stat then
				clear_deleted(buf.bufnr, buf.name)
			elseif err == "ENOENT" or err == "ENOTDIR" then
				vim.cmd.checktime(buf.bufnr)
			end
		end
	end
end

vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "CursorHoldI", "FocusGained" }, {
	group = group,
	callback = vim.schedule_wrap(check_files),
})
