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
		{ "<leader>Tt", function() require("neotest").run.run() end, desc = "Test: run nearest" },
		{ "<leader>Tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Test: run file" },
		{ "<leader>Ta", function() require("neotest").run.run(vim.uv.cwd()) end, desc = "Test: run all (cwd)" },
		{ "<leader>Tl", function() require("neotest").run.run_last() end, desc = "Test: run last" },
		{ "<leader>Td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Test: debug nearest" },
		{ "<leader>Ts", function() require("neotest").summary.toggle() end, desc = "Test: toggle summary" },
		{ "<leader>To", function() require("neotest").output.open({ enter = true }) end, desc = "Test: open output" },
		{ "<leader>TO", function() require("neotest").output_panel.toggle() end, desc = "Test: toggle output panel" },
		{ "<leader>Tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Test: toggle watch (file)" },
		{ "<leader>TS", function() require("neotest").run.stop() end, desc = "Test: stop" },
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
