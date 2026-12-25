return {
	"nvim-neotest/neotest",
	dependencies = {
		"nvim-neotest/nvim-nio",
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
		"nvim-neotest/neotest-python",
		"marilari88/neotest-vitest",
		"nvim-neotest/neotest-jest",
		"rcasia/neotest-java",
	},
	keys = {
		{ "<leader>Tt", function() require("neotest").run.run() end, desc = "Tests: ejecutar el más cercano" },
		{ "<leader>Tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Tests: ejecutar el archivo" },
		{ "<leader>Ta", function() require("neotest").run.run(vim.uv.cwd()) end, desc = "Tests: ejecutar todos los del proyecto" },
		{ "<leader>Tl", function() require("neotest").run.run_last() end, desc = "Tests: repetir el último" },
		{ "<leader>Td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Tests: depurar el más cercano" },
		{ "<leader>Ts", function() require("neotest").summary.toggle() end, desc = "Tests: mostrar u ocultar resumen" },
		{ "<leader>To", function() require("neotest").output.open({ enter = true }) end, desc = "Tests: ver salida del test" },
		{ "<leader>TO", function() require("neotest").output_panel.toggle() end, desc = "Tests: mostrar u ocultar panel de salida" },
		{ "<leader>Tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Tests: activar o quitar vigilancia del archivo" },
		{ "<leader>TS", function() require("neotest").run.stop() end, desc = "Tests: detener" },
	},
	config = function()
		-- Raíz del proyecto para jest (donde vive package.json)
		local function jest_cwd(file)
			return vim.fs.root(file, { "package.json" }) or vim.uv.cwd()
		end

		require("neotest").setup({
			adapters = {
				require("neotest-python")({
					dap = { justMyCode = false },
					runner = "pytest",
				}),
				require("rustaceanvim.neotest"),
				require("neotest-vitest"),
				require("neotest-jest")({
					jestCommand = "npx jest",
					cwd = jest_cwd,
				}),
				require("neotest-java")({}),
			},
		})
	end,
}
