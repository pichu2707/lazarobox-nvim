-- Formulas are drawn as images by snacks.image. Where the terminal cannot do
-- that inline (or a multiplexer drops the images), show them as text instead.

local M = {}

---@param image table Snacks.image
---@param use_text fun() called once when formulas must be shown as text
function M.setup(image, use_text)
	image.terminal.detect(function()
		local env = image.terminal.env()
		if env.placeholders then
			return
		end

		if not env.supported then
			-- The image under the cursor would open as an empty float
			image.config.doc.float = false
			for _, buf in ipairs(vim.api.nvim_list_bufs()) do
				pcall(vim.api.nvim_del_augroup_by_name, "snacks.image.doc." .. buf)
			end
			image.doc.hover_close()
		end
		use_text()
	end)
end

return M
