-- Atajos de contexto para el ecosistema LazaroBox.
-- Regla: aquí solo se decide QUÉ archivo usar (el del cursor); la lógica vive
-- en los CLIs (lazarobox-img, lazarobox-ascii). Lo de proyecto o de larga
-- duración (logs, lotes) pertenece a lazarobox-shell.
local M = {}

local IMAGE_EXT = { png = true, jpg = true, jpeg = true, webp = true, avif = true, gif = true, bmp = true, tiff = true }

local function notify(msg, level)
	vim.notify(msg, level or vim.log.levels.INFO, { title = "LazaroBox" })
end

local function is_image(path)
	local ext = path:match("%.([%w]+)$")
	return ext ~= nil and IMAGE_EXT[ext:lower()] == true
end

local function has_cli(bin)
	if vim.fn.executable(bin) == 1 then
		return true
	end
	notify(bin .. " no está en el PATH", vim.log.levels.ERROR)
	return false
end

-- Ruta bajo el cursor: entrada de Oil si estamos en Oil; si no, el buffer actual
local function target_path()
	if vim.bo.filetype == "oil" then
		local ok, oil = pcall(require, "oil")
		if ok then
			local entry, dir = oil.get_cursor_entry(), oil.get_current_dir()
			if entry and dir then
				return dir .. entry.name, entry.type == "directory"
			end
		end
		return nil
	end
	local name = vim.api.nvim_buf_get_name(0)
	if name == "" then
		return nil
	end
	return name, vim.fn.isdirectory(name) == 1
end

-- Última línea útil del resumen de lazarobox-img (ahorro y carpeta de salida)
local function summary(stdout)
	local saved, out
	for line in (stdout or ""):gmatch("[^\n]+") do
		saved = line:match("Ahorro total:%s*(.+)") or saved
		out = line:match("Carpeta de salida:%s*(.+)") or out
	end
	if saved and out then
		return ("Ahorro %s → %s"):format(vim.trim(saved), vim.trim(out))
	end
end

local function run_img(path, is_dir, extra_args)
	if not has_cli("lazarobox-img") then
		return
	end
	if not is_dir and not is_image(path) then
		notify("No es una imagen: " .. vim.fn.fnamemodify(path, ":t"), vim.log.levels.WARN)
		return
	end
	-- La salida (optimized-*) se crea junto a la imagen
	local cwd = vim.fn.fnamemodify(path, ":h")
	local cmd = vim.list_extend({ "lazarobox-img" }, extra_args or {})
	table.insert(cmd, path)
	notify("Optimizando " .. vim.fn.fnamemodify(path, ":t") .. "…")
	vim.system(cmd, { cwd = cwd, text = true }, function(res)
		vim.schedule(function()
			if res.code ~= 0 then
				notify("lazarobox-img falló:\n" .. (res.stderr ~= "" and res.stderr or res.stdout), vim.log.levels.ERROR)
				return
			end
			notify(summary(res.stdout) or "Imagen optimizada")
			if vim.bo.filetype == "oil" then
				pcall(function()
					require("oil.actions").refresh.callback()
				end)
			end
		end)
	end)
end

-- <leader>zi: optimiza con los valores por defecto (webp, calidad 80)
function M.optimize()
	local path, is_dir = target_path()
	if not path then
		notify("Pon el cursor sobre una imagen o carpeta (en Oil) o abre una imagen", vim.log.levels.WARN)
		return
	end
	run_img(path, is_dir)
end

-- <leader>zI: elige formato, calidad y ancho máximo antes de optimizar
function M.optimize_with_options()
	local path, is_dir = target_path()
	if not path then
		notify("Pon el cursor sobre una imagen o carpeta (en Oil) o abre una imagen", vim.log.levels.WARN)
		return
	end
	vim.ui.select({ "webp", "avif", "jpeg", "png" }, { prompt = "Formato de salida" }, function(format)
		if not format then
			return
		end
		vim.ui.input({ prompt = "Calidad (1-100): ", default = "80" }, function(quality)
			if not quality then
				return
			end
			vim.ui.input({ prompt = "Ancho máximo (vacío = original): " }, function(width)
				if width == nil then
					return
				end
				local args = { "--format", format, "--quality", quality }
				if vim.trim(width) ~= "" then
					vim.list_extend(args, { "--width", vim.trim(width) })
				end
				run_img(path, is_dir, args)
			end)
		end)
	end)
end

local function insert_ascii(image, preset, bufnr, row)
	vim.system({ "lazarobox-ascii", image, "--preset", preset }, { text = true }, function(res)
		vim.schedule(function()
			if res.code ~= 0 or res.stdout == "" then
				notify("lazarobox-ascii falló:\n" .. (res.stderr or ""), vim.log.levels.ERROR)
				return
			end
			local lines = vim.split(res.stdout:gsub("\n+$", ""), "\n")
			vim.api.nvim_buf_set_lines(bufnr, row, row, false, lines)
			notify(("Arte insertado (%d líneas, preset %s)"):format(#lines, preset))
		end)
	end)
end

-- <leader>za: elige una imagen y un preset, e inserta el arte bajo el cursor
function M.insert_ascii()
	if not has_cli("lazarobox-ascii") then
		return
	end
	if not vim.bo.modifiable or vim.bo.filetype == "oil" then
		notify("Abre el archivo donde quieres insertar el arte", vim.log.levels.WARN)
		return
	end
	local bufnr = vim.api.nvim_get_current_buf()
	local row = vim.api.nvim_win_get_cursor(0)[1]

	local function pick_preset(image)
		vim.ui.select({ "readme", "banner", "logo", "avatar", "icon" }, { prompt = "Preset" }, function(preset)
			if preset then
				insert_ascii(image, preset, bufnr, row)
			end
		end)
	end

	Snacks.picker.files({
		title = "Imagen para lazarobox-ascii",
		ft = { "png", "jpg", "jpeg", "webp", "gif", "bmp" },
		confirm = function(picker, item)
			picker:close()
			if item then
				pick_preset(Snacks.picker.util.path(item))
			end
		end,
	})
end

function M.setup()
	vim.keymap.set("n", "<leader>zi", M.optimize, { desc = "LazaroBox: optimizar imagen o carpeta" })
	vim.keymap.set("n", "<leader>zI", M.optimize_with_options, { desc = "LazaroBox: optimizar eligiendo formato y calidad" })
	vim.keymap.set("n", "<leader>za", M.insert_ascii, { desc = "LazaroBox: insertar arte ASCII de una imagen" })
end

return M
