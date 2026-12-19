local layouts = require("debugging.layouts")
local M = {}

local function update_ui(action, reset)
	local dapui = require("dapui")
	local ui_buffers = {}
	for _, layout in ipairs(layouts) do
		for _, element in ipairs(layout.elements) do
			ui_buffers[dapui.elements[element.id].buffer()] = true
		end
	end
	-- Element buffers can also be displayed outside the managed layouts (e.g. the REPL).
	local ui_windows = {}
	for _, layout in ipairs(require("dapui.windows").layouts) do
		for _, win in pairs(layout.opened_wins) do
			ui_windows[win] = true
		end
	end

	local has_ui, editorless_windows = false, {}
	for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
		local has_editor, ui_window = false, nil
		for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
			if vim.api.nvim_win_get_config(win).relative == "" then
				if ui_windows[win] then
					has_ui = true
					ui_window = win
				elseif not ui_buffers[vim.api.nvim_win_get_buf(win)] then
					has_editor = true
				end
			end
		end
		if ui_window and not has_editor then
			editorless_windows[#editorless_windows + 1] = ui_window
		end
	end
	if action == "toggle" then
		action = has_ui and "close" or "open"
		reset = action == "open"
	end
	-- Preserve each UI-only tab before DAP UI closes its last pane.
	if action == "close" and #editorless_windows > 0 then
		local buffer
		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if vim.bo[buf].buflisted and not ui_buffers[buf] then
				buffer = buf
				break
			end
		end
		for _, win in ipairs(editorless_windows) do
			vim.api.nvim_win_call(win, function()
				vim.cmd(buffer and ("topleft sbuffer " .. buffer) or "topleft new")
			end)
		end
	end
	dapui[action]({ reset = reset })
end

function M.open()
	update_ui("open")
end

function M.close()
	update_ui("close")
end

function M.toggle()
	update_ui("toggle")
end

function M.reset()
	update_ui("close")
	update_ui("open", true)
end

return M
