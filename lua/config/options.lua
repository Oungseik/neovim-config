vim.g.mapleader = " "
vim.g.maplocalleader = ";"

vim.g.neovide_progress_bar_enabled = false

vim.o.foldmethod = "indent"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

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

vim.opt.undofile = true
vim.opt.undodir = vim.fn.expand("~/.local/share/nvim/undo")

vim.o.autoread = true
