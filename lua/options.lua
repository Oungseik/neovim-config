vim.o.foldmethod = "indent"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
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
vim.wo.number = true
vim.o.cursorline = true
-- vim.o.signcolumn = "yes"
vim.o.ignorecase = true
vim.o.relativenumber = false
vim.o.showmode = false
vim.o.breakindent = true
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.showtabline = 2
vim.o.smartindent = true
vim.o.softtabstop = 2
vim.o.tabstop = 2
vim.o.termguicolors = true
vim.o.wrap = false
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.scrolloff = 3
vim.opt.maxcombine = 6

vim.o.foldenable = true
vim.o.foldcolumn = "0"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.winborder = "rounded"

vim.opt.clipboard = "unnamedplus"
vim.cmd.colorscheme("kanagawa")

vim.opt.undofile = true
vim.opt.undodir = vim.fn.expand("~/.local/share/nvim/undo")

vim.keymap.set("t", "<esc><esc>", "<C-\\><C-n>")

vim.diagnostic.config({
	virtual_text = false,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.HINT] = "󰌵",
			[vim.diagnostic.severity.INFO] = "",
		},
	},
})

vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DapBreakpoint" })
vim.fn.sign_define("DapBreakpointCondition", { text = "", texthl = "DapBreakpointCondition" })
vim.fn.sign_define("DapBreakpointRejected", { text = "◆", texthl = "DapBreakpointRejected" })
vim.fn.sign_define("DapStopped", { text = "", texthl = "DapStopped" })

vim.o.autoread = true

vim.api.nvim_create_autocmd("FileType", {
	pattern = "json",
	callback = function()
		vim.bo.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
})

vim.filetype.add({
	extension = {
		mdx = "markdown",
		env = "sh",
	},
	filename = {
		[".env"] = "sh",
	},
	pattern = {
		[".env"] = "sh",
	},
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
