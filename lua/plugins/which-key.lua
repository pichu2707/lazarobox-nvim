return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show()
			end,
			desc = "Ayuda: ver todos los atajos",
		},
	},
	config = function()
		local wk = require("which-key")

		wk.setup({})

		local nx = { "n", "x" }
		wk.add({
			{ "<leader>a", group = "IA (Claude)", mode = nx },
			{ "<leader>b", group = "Buffers / Biome" },
			{ "<leader>c", group = "Código: acciones, docs y REPL", mode = nx },
			{ "<leader>co", group = "IA: CodeCompanion" },
			{ "<leader>d", group = "Depurar (DAP)", mode = nx },
			{ "<leader>D", group = "Bases de datos" },
			{ "<leader>f", group = "Buscar" },
			{ "<leader>g", group = "Git", mode = nx },
			{ "<leader>G", group = "GitHub" },
			{ "<leader>h", group = "Harpoon / cambios de Git", mode = nx },
			{ "<leader>ht", group = "Git: mostrar u ocultar" },
			{ "<leader>i", group = "Imágenes / REPL" },
			{ "<leader>j", group = "REPL de JavaScript" },
			{ "<leader>l", group = "LSP / lint / formato", mode = nx },
			{ "<leader>L", group = "Live server" },
			{ "<leader>m", group = "Media / Markdown" },
			{ "<leader>M", group = "Multicursor", mode = nx },
			{ "<leader>O", group = "OpenCode", mode = nx },
			{ "<leader>OD", group = "OpenCode: depuración", mode = nx },
			{ "<leader>Or", group = "OpenCode: revertir o restaurar", mode = nx },
			{ "<leader>Ot", group = "OpenCode: foco y detalles", mode = nx },
			{ "<leader>p", group = "REPL de Python" },
			{ "<leader>r", group = "Renombrar (LSP)" },
			{ "<leader>R", group = "Rust" },
			{ "<leader>s", group = "Buscar / REPL", mode = nx },
			{ "<leader>t", group = "Terminal / REPL de TypeScript" },
			{ "<leader>T", group = "Tests" },
			{ "<leader>v", group = "Servidor de desarrollo (npm)" },
			{ "<leader>w", group = "Ventanas" },
			{ "<leader>z", group = "LazaroBox: imágenes y ASCII" },
		})
	end,
}
