-- Preview of the image whose path is under the cursor. Every path that cannot
-- be drawn in Neovim ends in the system viewer or in a visible message.

local M = {}

local function notify(msg, level)
	vim.notify(msg, level or vim.log.levels.WARN, { title = "Imagen" })
end

local function show_float(path)
	local snacks = require("snacks")
	local buf = vim.api.nvim_create_buf(false, true)
	vim.bo[buf].bufhidden = "wipe"
	local width = math.floor(vim.o.columns * 0.8)
	local height = math.floor(vim.o.lines * 0.8)
	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((vim.o.columns - width) / 2),
		row = math.floor((vim.o.lines - height) / 2),
		border = "rounded",
		title = " " .. vim.fn.fnamemodify(path, ":t") .. " (q cierra) ",
	})
	for _, lhs in ipairs({ "q", "<Esc>" }) do
		vim.keymap.set("n", lhs, "<cmd>close<cr>", { buffer = buf, desc = "Imagen: cerrar vista previa" })
	end
	local ok, err = pcall(snacks.image.buf.attach, buf, { src = path })
	if not ok then
		vim.api.nvim_win_close(win, true)
		error(err, 0)
	end
end

local default_deps = {
	readable = function(path)
		return vim.fn.filereadable(path) == 1
	end,
	is_image = function(path)
		local ok, snacks = pcall(require, "snacks")
		return ok and snacks.image.supports_file(path)
	end,
	-- snacks.image is configured with force = true, so ask the terminal itself
	can_render = function()
		local ok, snacks = pcall(require, "snacks")
		return ok and snacks.image.terminal.env().supported == true
	end,
	show = show_float,
	---@return string? err
	open = function(path)
		local _, err = vim.ui.open(path)
		return err
	end,
	notify = notify,
}

---@param src string path or URL under the cursor
---@param base string directory that relative paths are resolved against
---@param deps? table overrides for tests
function M.run(src, base, deps)
	deps = deps or default_deps
	if src == "" then
		deps.notify("No hay ninguna ruta bajo el cursor")
		return
	end

	local function open(path)
		local err = deps.open(path)
		if err then
			deps.notify("No se pudo abrir " .. path .. ": " .. err, vim.log.levels.ERROR)
		end
	end

	if src:match("^%a[%w+.-]+://") then
		return open(src)
	end

	local path = vim.fs.normalize(src)
	if not (path:match("^/") or path:match("^%a:")) then
		path = vim.fs.normalize(base .. "/" .. path)
	end

	if not deps.readable(path) then
		deps.notify("No se encuentra el archivo: " .. path, vim.log.levels.ERROR)
		return
	end
	if not deps.is_image(path) then
		deps.notify("No es una imagen; se abre con la aplicación del sistema")
		return open(path)
	end
	if not deps.can_render() then
		deps.notify("El terminal no dibuja imágenes; se abre con el visor del sistema")
		return open(path)
	end

	local ok, err = pcall(deps.show, path)
	if not ok then
		deps.notify("Falló la vista previa (" .. tostring(err) .. "); se abre con el visor del sistema")
		open(path)
	end
end

--- Preview the image path under the cursor.
function M.preview()
	local base = vim.fn.expand("%:p:h")
	if vim.bo.filetype == "oil" then
		local ok, oil = pcall(require, "oil")
		base = ok and oil.get_current_dir() or base
	end
	M.run(vim.fn.expand("<cfile>"), base)
end

return M
