local map = vim.keymap.set
local recursive = { remap = true }

map("n", "<leader>q", ":q<CR>", { silent = true, desc = "Quit" })
map("n", "<leader>U", ":Lazy update<CR>", { silent = true, desc = "Update Plugins" })
map("n", "<C-s>", ":w<cr>", recursive)
map("n", "<leader>w", ":w<CR>", { silent = true, desc = "Save" })
map("n", "<leader>h", ":set invhlsearch<cr>", { silent = true, desc = "Toggle Hightlight" })

-- swapping lines
map("n", "<M-j>", ":m .+1<cr>==", recursive)
map("n", "<M-k>", ":m .-2<cr>==", recursive)
map("v", "<M-j>", ":m '>+1<cr>gv=gv", recursive)
map("v", "<M-k>", ":m '<-2<cr>gv=gv", recursive)

-- select and indent
map("v", ">", ">gv", recursive)
map("v", "<", "<gv", recursive)

-- windows related keymaps
map("n", "<C-h>", "<C-w>h", recursive)
map("n", "<C-j>", "<C-w>j", recursive)
map("n", "<C-k>", "<C-w>k", recursive)
map("n", "<C-l>", "<C-w>l", recursive)

map("i", "<C-l>", "<End>", recursive)
map("t", "<esc><esc>", "<C-\\><C-n>")

-- lsp
map("n", "<leader>l", "<Nop>", { silent = true, desc = "+LSP" })
map("n", "<leader>lq", function()
	vim.fn.setqflist({}, " ", { title = "Diagnostics", items = vim.diagnostic.toqflist(vim.diagnostic.get(0)) })
	vim.cmd.cwindow()
end, { silent = true, desc = "Buffer Diagnostics Quickfix" })
map("n", "<leader>la", vim.lsp.buf.code_action, { silent = true, desc = "Action" })
map("n", "<leader>lr", vim.lsp.buf.rename, { silent = true, desc = "Rename" })
map("n", "gd", vim.lsp.buf.definition, { silent = true, desc = "Go to Definition" })
map("n", "K", function()
	vim.lsp.buf.hover({ border = "rounded" })
end, { silent = true, desc = "Hover" })

-- Use Neovim's native commenting with the existing shortcut.
map("n", "<leader>/", "gcc", { remap = true, silent = true, desc = "Toggle comment line" })
map("x", "<leader>/", "gc", { remap = true, silent = true, desc = "Toggle comment" })
