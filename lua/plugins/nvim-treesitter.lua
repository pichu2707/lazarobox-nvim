return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false, -- the main branch does not support lazy-loading
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.setup({})

		-- Note: "norg" is not part of nvim-treesitter's main parser list.
		-- neorg (currently disabled) installs its own parser via :Neorg sync-parsers.
		ts.install({
			"lua",
			"vim",
			"vimdoc",
			"query",
			"markdown",
			"markdown_inline",
			"bash",
			"javascript",
			"typescript",
			"tsx",
			"json",
			"python",
			"rust",
			"html",
			"css",
			"sql",
			"latex",
			"mermaid",
		})

		-- Highlighting is provided by Neovim itself; start it per buffer.
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("lazarobox_treesitter", { clear = true }),
			callback = function(args)
				-- VimTeX needs its own syntax in tex buffers (math detection).
				-- The latex parser stays installed for snacks.image.
				if args.match == "tex" then
					return
				end
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
