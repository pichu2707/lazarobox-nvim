local guide = require("lazarobox.guide")
local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
local file = root .. "/ATAJOS_EJECUTAR_CODIGO.md"

describe("guide.open", function()
	it("shows the guide read-only in a float and reuses it", function()
		local win = guide.open(file)
		local buf = vim.api.nvim_win_get_buf(win)
		assert_eq("editor", vim.api.nvim_win_get_config(win).relative)
		assert_eq(false, vim.bo[buf].modifiable)
		assert_eq("markdown", vim.bo[buf].filetype)
		assert_eq(win, guide.open(file))
		vim.api.nvim_win_close(win, true)
	end)

	it("closes with q", function()
		local win = guide.open(file)
		vim.api.nvim_feedkeys("q", "x", false)
		assert_eq(false, vim.api.nvim_win_is_valid(win))
	end)

	it("returns nil when the guide is missing", function()
		local notify = vim.notify
		vim.notify = function() end
		local win = guide.open(root .. "/missing.md")
		vim.notify = notify
		assert_eq(nil, win)
	end)
end)
