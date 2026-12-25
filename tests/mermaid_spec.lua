local mermaid = require("lazarobox.mermaid")

local function split(preview)
	vim.cmd("new")
	if preview then
		vim.b.lazarobox_mermaid_preview = true
	end
	return vim.api.nvim_get_current_win()
end

describe("mermaid.reusable_win", function()
	it("reuses only another window that still shows a preview", function()
		local source = vim.api.nvim_get_current_win()
		local preview, other = split(true), split(false)
		assert_eq(true, mermaid.reusable_win(preview, source))
		assert_eq(false, mermaid.reusable_win(other, source))
		assert_eq(false, mermaid.reusable_win(preview, preview))
		assert_eq(false, mermaid.reusable_win(nil, source))
		vim.api.nvim_win_close(preview, true)
		assert_eq(false, mermaid.reusable_win(preview, source))
		vim.api.nvim_win_close(other, true)
	end)
end)
