-- Python del sistema para Mason sin secuestrar el PATH de Neovim.
-- Antes se anteponia /usr/bin entero, lo que hacia que cargo, node, etc. de
-- /usr/bin ganaran a las versiones de usuario (~/.cargo/bin, nvm...). Ahora
-- solo se antepone una carpeta con enlaces python3/python al interprete del
-- sistema, asi Mason evita el Python de uv y el resto de herramientas no cambia.
local M = {}

M.SYSTEM_PYTHON = "/usr/bin/python3"

-- Devuelve PATH con dir delante (sin duplicarlo si ya va primero)
function M.prepend(path, dir)
	if path == nil or path == "" then
		return dir
	end
	if path == dir or vim.startswith(path, dir .. ":") then
		return path
	end
	return dir .. ":" .. path
end

-- Crea dir/python3 y dir/python apuntando a system_python. false si no existe.
function M.ensure(dir, system_python)
	if not vim.uv.fs_stat(system_python) then
		return false
	end
	vim.fn.mkdir(dir, "p")
	for _, name in ipairs({ "python3", "python" }) do
		local link = dir .. "/" .. name
		if vim.uv.fs_readlink(link) ~= system_python then
			vim.uv.fs_unlink(link)
			if not vim.uv.fs_symlink(system_python, link) then
				return false
			end
		end
	end
	return true
end

-- Prepara la carpeta de enlaces y la antepone al PATH de Neovim
function M.setup()
	local dir = vim.fn.stdpath("data") .. "/python-shim"
	if M.ensure(dir, M.SYSTEM_PYTHON) then
		vim.env.PATH = M.prepend(vim.env.PATH, dir)
	end
end

return M
