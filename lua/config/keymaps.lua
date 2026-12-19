local map = vim.keymap.set

map("n", "<leader>q", "<cmd>quit<cr>", { silent = true, desc = "Quit" })
map("n", "<leader>U", "<cmd>Lazy update<cr>", { silent = true, desc = "Update plugins" })
map("n", "<C-s>", "<cmd>write<cr>", { remap = true, desc = "Save file" })
map("n", "<leader>w", "<cmd>write<cr>", { silent = true, desc = "Save file" })
map("n", "<leader>h", "<cmd>set invhlsearch<cr>", { silent = true, desc = "Toggle search highlighting" })

-- Use : so counts and Visual selections supply the range to :move.
map("n", "<M-j>", ":move .+1<cr>==", { remap = true, desc = "Move line down" })
map("n", "<M-k>", ":move .-2<cr>==", { remap = true, desc = "Move line up" })
map("v", "<M-j>", ":move '>+1<cr>gv=gv", { remap = true, desc = "Move selection down" })
map("v", "<M-k>", ":move '<-2<cr>gv=gv", { remap = true, desc = "Move selection up" })

map("v", ">", ">gv", { remap = true, desc = "Indent selection" })
map("v", "<", "<gv", { remap = true, desc = "Unindent selection" })

-- Windows
map("n", "<C-h>", "<C-w>h", { remap = true, desc = "Focus window to the left" })
map("n", "<C-j>", "<C-w>j", { remap = true, desc = "Focus window below" })
map("n", "<C-k>", "<C-w>k", { remap = true, desc = "Focus window above" })
map("n", "<C-l>", "<C-w>l", { remap = true, desc = "Focus window to the right" })

map("i", "<C-l>", "<End>", { remap = true, desc = "Move to end of line" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- LSP
map("n", "<leader>l", "<Nop>", { silent = true, desc = "+LSP" })
map("n", "<leader>lq", function()
	vim.fn.setqflist({}, " ", { title = "Diagnostics", items = vim.diagnostic.toqflist(vim.diagnostic.get(0)) })
	vim.cmd.cwindow()
end, { silent = true, desc = "List buffer diagnostics in quickfix" })
map("n", "<leader>la", vim.lsp.buf.code_action, { silent = true, desc = "Show code actions" })
map("n", "<leader>lr", vim.lsp.buf.rename, { silent = true, desc = "Rename symbol" })
map("n", "gd", vim.lsp.buf.definition, { silent = true, desc = "Go to definition" })
map("n", "K", function()
	vim.lsp.buf.hover({ border = "rounded" })
end, { silent = true, desc = "Show hover documentation" })

-- Use Neovim's native commenting with the existing shortcut.
map("n", "<leader>/", "gcc", { remap = true, silent = true, desc = "Toggle line comment" })
map("x", "<leader>/", "gc", { remap = true, silent = true, desc = "Toggle selection comment" })
