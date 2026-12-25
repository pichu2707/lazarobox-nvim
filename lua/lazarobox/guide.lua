-- Opens the keymap guide read-only in a float, from any working directory.

local M = {}

local win

local function default_path()
	return vim.fs.joinpath(vim.fn.stdpath("config"), "ATAJOS_EJECUTAR_CODIGO.md")
end

---@param path? string defaults to the guide shipped with this config
---@return integer? win
function M.open(path)
	path = path or default_path()
	if win and vim.api.nvim_win_is_valid(win) then
		vim.api.nvim_set_current_win(win)
		return win
	end
	if vim.fn.filereadable(path) == 0 then
		vim.notify("No se encuentra la guía: " .. path, vim.log.levels.ERROR, { title = "Atajos" })
		return nil
	end

	-- A scratch copy, so nothing can edit, lint or format the real file
	local buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.fn.readfile(path))
	vim.bo[buf].bufhidden = "wipe"
	vim.bo[buf].modifiable = false
	vim.bo[buf].readonly = true

	local width = math.max(20, math.min(100, vim.o.columns - 4))
	local height = math.max(5, math.floor(vim.o.lines * 0.85))
	win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((vim.o.columns - width) / 2),
		row = math.floor((vim.o.lines - height) / 2 - 1),
		border = "rounded",
		title = " Atajos (q cierra, / busca) ",
		title_pos = "center",
	})
	vim.wo[win].wrap = true
	vim.wo[win].linebreak = true
	vim.wo[win].number = false
	vim.wo[win].relativenumber = false

	for _, lhs in ipairs({ "q", "<Esc>" }) do
		vim.keymap.set("n", lhs, "<cmd>close<cr>", { buffer = buf, desc = "Atajos: cerrar la guía" })
	end
	-- Set last: markdown plugins attach on this event
	vim.bo[buf].filetype = "markdown"
	return win
end

function M.setup()
	vim.keymap.set("n", "<leader>H", function()
		M.open()
	end, { desc = "Ayuda: abrir la guía de atajos" })
	vim.api.nvim_create_user_command("Atajos", function()
		M.open()
	end, { desc = "Abrir la guía de atajos" })
end

return M
