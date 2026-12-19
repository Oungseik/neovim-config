local M = {}

local function cwd_relative_path(path)
	local dir = vim.fs.normalize(vim.fn.getcwd(), { expand_env = false })
	path = vim.fs.normalize(path, { expand_env = false })
	local up = ""
	while true do
		local prefix = dir:gsub("/$", "") .. "/"
		if vim.startswith(path, prefix) then
			return up .. path:sub(#prefix + 1)
		end
		local parent = vim.fs.dirname(dir)
		if parent == dir then
			return path -- A file on another drive has no relative path.
		end
		dir = parent
		up = up .. "../"
	end
end

function M.copy()
	local file = vim.api.nvim_buf_get_name(0)
	if file == "" or vim.bo.buftype ~= "" then
		vim.notify("Open or save a file to copy its location", vim.log.levels.WARN)
		return
	end

	-- The Visual anchor is the cursor itself in Normal mode.
	local anchor, cursor = vim.fn.line("v"), vim.fn.line(".")
	local first, last = math.min(anchor, cursor), math.max(anchor, cursor)
	local reference = cwd_relative_path(file) .. ":" .. first
	if last > first then
		reference = reference .. "-" .. last
	end
	vim.fn.setreg("+", reference, "v")
	if vim.fn.mode() ~= "n" then
		vim.cmd.normal({ vim.keycode("<Esc>"), bang = true })
	end
end

return M
