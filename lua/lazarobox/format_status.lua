-- Reports what <leader>lF promises: whether format on save is active and what
-- would actually format the current buffer.

local M = {}

---@param conform table the conform module
---@param ctx { enabled: boolean, filetype: string, lsp: string[], buf?: integer }
function M.collect(conform, ctx)
	local available = {}
	for _, formatter in ipairs(conform.list_formatters(ctx.buf)) do
		available[formatter.name] = true
	end

	local info = {
		enabled = ctx.enabled,
		filetype = ctx.filetype,
		lsp = ctx.lsp,
		formatters = {},
		unavailable = {},
	}
	for _, name in ipairs(conform.list_formatters_for_buffer(ctx.buf)) do
		table.insert(available[name] and info.formatters or info.unavailable, name)
	end
	return info
end

---@return string
function M.message(info)
	local formatters
	if #info.formatters > 0 then
		formatters = table.concat(info.formatters, ", ")
	elseif #info.lsp > 0 then
		formatters = "ninguno; se usa el LSP (" .. table.concat(info.lsp, ", ") .. ")"
	else
		formatters = info.filetype == "" and "ninguno (archivo sin tipo)" or "ninguno para '" .. info.filetype .. "'"
	end

	local lines = {
		"Formato al guardar: " .. (info.enabled and "activado" or "desactivado"),
		"Formateadores: " .. formatters,
	}
	if #info.unavailable > 0 then
		table.insert(lines, "No disponibles aquí: " .. table.concat(info.unavailable, ", "))
	end
	return table.concat(lines, "\n")
end

-- conform registers its BufWritePre hook only when format_on_save is set, and
-- that hook skips special buffers
local function enabled_on_save(buf)
	local ok, hooks = pcall(vim.api.nvim_get_autocmds, { group = "Conform", event = "BufWritePre" })
	return ok and #hooks > 0 and vim.bo[buf].buftype == ""
end

--- Notify the format-on-save status of the current buffer.
function M.report()
	local buf = vim.api.nvim_get_current_buf()
	local lsp = vim.tbl_map(function(client)
		return client.name
	end, vim.lsp.get_clients({ bufnr = buf, method = "textDocument/formatting" }))

	local info = M.collect(require("conform"), {
		buf = buf,
		enabled = enabled_on_save(buf),
		filetype = vim.bo[buf].filetype,
		lsp = lsp,
	})
	vim.notify(M.message(info), vim.log.levels.INFO, { title = "Formato" })
end

return M
