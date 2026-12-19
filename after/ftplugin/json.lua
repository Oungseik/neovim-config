-- JSONC also sources the JSON ftplugin.
if vim.bo.filetype ~= "json" then
	return
end

vim.bo.formatexpr = "v:lua.require'conform'.formatexpr()"
vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "") .. "\nsetlocal formatexpr<"
