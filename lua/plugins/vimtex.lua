-- LaTeX: VimTeX builds with tectonic and owns syntax highlighting in .tex
-- buffers (treesitter is not started there, see nvim-treesitter.lua).
-- texlab only provides LSP features (see lsp.lua).

-- VimTeX defaults under <localleader>l are trimmed to the few maps defined
-- below. K stays with the global LSP hover.
local disabled_defaults = { "K" }
for _, suffix in ipairs({
	"i", "I", "t", "T", "q", "v", "r", "l", "L", "k", "K", "e", "o",
	"g", "G", "c", "C", "m", "x", "X", "s", "S", "a",
}) do
	table.insert(disabled_defaults, "<localleader>l" .. suffix)
end

local function set_keymaps(buf)
	local function map(suffix, rhs, desc)
		vim.keymap.set("n", "<localleader>l" .. suffix, rhs, { buffer = buf, desc = desc })
	end

	map("l", "<cmd>VimtexCompile<cr>", "LaTeX: compilar (o detener)")
	map("v", "<cmd>VimtexView<cr>", "LaTeX: ver el PDF")
	map("e", function()
		require("lazarobox.tectonic").show_errors()
	end, "LaTeX: ver errores de compilación")
	map("w", function()
		vim.g.lazarobox_tex_compile_on_save = not vim.g.lazarobox_tex_compile_on_save
		local state = vim.g.lazarobox_tex_compile_on_save and "on" or "off"
		vim.notify("Compile on save " .. state, vim.log.levels.INFO, { title = "LaTeX" })
	end, "LaTeX: activar o quitar compilar al guardar")
	map("c", "<cmd>VimtexClean<cr>", "LaTeX: borrar archivos auxiliares")
	map("t", "<cmd>VimtexTocToggle<cr>", "LaTeX: índice del documento")

	-- VimTeX's own visual map, redefined only to give it a description
	vim.keymap.set("x", "<localleader>lL", "<Plug>(vimtex-compile-selected)", {
		buffer = buf,
		desc = "LaTeX: compilar la selección",
	})

	local ok, wk = pcall(require, "which-key")
	if ok then
		wk.add({ { "<localleader>l", group = "LaTeX", buffer = buf, mode = { "n", "x" } } })
	end
end

return {
	"lervag/vimtex",
	lazy = false, -- VimTeX must not be lazy-loaded (see its README)
	init = function()
		vim.g.tex_flavor = "latex"
		-- latexmk only as a fallback for machines with TeX Live and no tectonic
		local use_latexmk = vim.fn.executable("tectonic") == 0 and vim.fn.executable("latexmk") == 1
		vim.g.vimtex_compiler_method = use_latexmk and "latexmk" or "tectonic"
		vim.g.vimtex_quickfix_open_on_warning = 0
		vim.g.vimtex_mappings_disable = { n = disabled_defaults }

		-- Okular gives forward search; otherwise VimTeX's per-OS default viewer
		if vim.fn.executable("okular") == 1 then
			vim.g.vimtex_view_general_viewer = "okular"
			vim.g.vimtex_view_general_options = [[--unique file:@pdf\#src:@line@tex]]
		end

		require("lazarobox.tectonic").setup()

		local group = vim.api.nvim_create_augroup("lazarobox_latex", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = "tex",
			callback = function(args)
				set_keymaps(args.buf)
			end,
		})
		-- tectonic is single-shot, so "continuous" mode is emulated on write.
		-- Off by default; toggle with <localleader>lw.
		vim.api.nvim_create_autocmd("BufWritePost", {
			group = group,
			pattern = "*.tex",
			callback = function()
				if vim.g.lazarobox_tex_compile_on_save and vim.b.vimtex then
					require("lazarobox.tectonic").compile_on_save()
				end
			end,
		})
	end,
}
