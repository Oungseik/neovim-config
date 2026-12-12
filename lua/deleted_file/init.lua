local M = {}

local function clear_deleted_file(bufnr, path)
	if vim.b[bufnr].deleted_file_path == path then
		vim.b[bufnr].deleted_file_path = nil
		vim.cmd.redrawtabline()
	end
end

local function notify_deleted(path)
	path = vim.fn.strtrans(vim.fn.fnamemodify(path, ":~:."))
	local ok, fidget = pcall(require, "fidget")
	if ok then
		fidget.notify(path .. " was deleted from disk. Buffer kept open.", vim.log.levels.WARN)
	else
		-- Keep long paths on one command line so the message doesn't require Enter.
		local format = "%." .. vim.v.echospace .. "S"
		local message = vim.fn.printf(format, "E211: File no longer available: " .. path)
		vim.api.nvim_echo({ { message, "ErrorMsg" } }, true, {})
	end
end

local function file_changed(event)
	if vim.v.fcs_reason ~= "deleted" then
		clear_deleted_file(event.buf, event.match)
		vim.v.fcs_choice = "ask"
		return
	end

	vim.v.fcs_choice = ""
	if vim.b[event.buf].deleted_file_path ~= event.match then
		vim.b[event.buf].deleted_file_path = event.match
		vim.cmd.redrawtabline()
		notify_deleted(event.match)
	end
end

local function check_files()
	if vim.fn.mode() == "c" then
		return
	end
	vim.cmd.checktime()
	-- Plain :checktime skips buffers without a window, but bufferline still shows them.
	for _, buf in ipairs(vim.fn.getbufinfo({ bufloaded = 1, buflisted = 1 })) do
		if buf.hidden == 1 and buf.name ~= "" and vim.bo[buf.bufnr].buftype == "" then
			local stat, _, err = vim.uv.fs_stat(buf.name)
			if stat then
				clear_deleted_file(buf.bufnr, buf.name)
			elseif err == "ENOENT" or err == "ENOTDIR" then
				vim.cmd.checktime(buf.bufnr)
			end
		end
	end
end

function M.setup()
	local group = vim.api.nvim_create_augroup("deleted_file", { clear = true })
	vim.api.nvim_create_autocmd("FileChangedShell", { group = group, callback = file_changed })
	vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
		group = group,
		callback = function(event)
			clear_deleted_file(event.buf, event.match)
		end,
	})
	vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "CursorHoldI", "FocusGained" }, {
		group = group,
		callback = vim.schedule_wrap(check_files),
	})
end

return M
