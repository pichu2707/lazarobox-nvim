return {
	"folke/snacks.nvim",
	-- commit = "bc0630e", -- Descomenta esta línea si usas Neovim < 0.10
	priority = 1000,
	lazy = false,
	init = function()
		-- Lobo del dashboard en cian neón, como la portada de lazarobox-img
		local function wolf_hl()
			vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#00E5E5" })
		end
		wolf_hl()
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("lazarobox_dashboard_hl", { clear = true }),
			callback = wolf_hl,
		})
	end,
	---@type snacks.Config
	opts = {
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			preset = {
				header = [[
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠶⠶⠦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢨⣏⣍⣻⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⡟⣀⣤⣄⡋⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣶⡛⣻⣷⣆⣀⡀⠀⠀⠀⠀⠀⠀⢀⡗⣶⣿⣓⡛⣿⣆⡷⣶⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠨⣿⡿⣿⣷⡏⠿⡍⠟⠿⢶⠤⠀⠀⠀⠠⣾⣵⣿⣿⠅⠀⠉⣿⣧⡯⠧⢤⡤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣿⣽⣿⣿⣇⡍⢁⣤⣤⡿⣿⡟⠉⣽⣿⣿⣿⣿⡄⠀⠀⠀⢿⣿⣥⣍⠛⣿⣧⣄⡀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣗⠛⢃⣀⣶⡟⠛⠂⠀⠂⣀⠖⠒⣿⣿⣿⣿⣂⠀⠀⠀⢸⣿⣿⣷⡖⠐⣛⣿⣷⣶⣆⣂⡂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⡿⢇⣴⡾⠟⠉⠀⠀⠀⠀⠂⠀⠄⠀⠉⠿⡿⡿⠇⠀⠀⡀⠾⡿⠉⣿⠖⡄⠀⠿⣿⣿⣿⣧⡤⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣡⡾⠟⠁⠄⠀⠀⠀⠀⠀⠀⠀⠉⠉⠄⠀⠀⠀⠀⠬⣿⢿⣶⣶⣿⡿⠙⡯⠀⠀⠉⠽⡿⣿⡷⣿⠧⠄⠄⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⡿⠍⠥⠁⠀⠀⠀⣤⡤⠭⠍⠉⠄⠄⠍⠯⣧⡤⡄⠀⠉⠿⠿⣿⣿⡧⠄⡯⠁⠀⠀⠁⠯⣿⣧⣶⣧⣄⡅⠁⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⡟⡁⠁⠁⠀⠀⠄⡅⡏⠅⠍⠁⠌⠁⠄⠄⠀⡁⡉⠿⡯⡄⠀⠀⠉⠉⡉⡀⠅⠀⠀⡀⡀⡁⠉⠯⠿⠟⠿⡿⠿⡧⡦⠄⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣧⡆⠀⠀⢠⣿⣿⣇⣁⣀⣀⣀⣀⡀⠀⡀⡀⡃⠗⠆⠉⠉⠿⣆⣀⡀⠀⠁⠂⠀⠀⡁⡀⠁⡗⠂⠂⡿⡷⣆⣆⡀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⣷⠘⠿⡆⠀⠀⢾⣿⡿⠎⡉⣉⠉⢉⡉⠃⠀⠆⠀⠀⠀⠀⠀⠀⠄⠀⠓⠷⠶⡀⠀⠀⠀⠀⠀⠆⠷⡦⡆⠀⠧⢾⣿⣷⣶⠆⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢿⡇⡬⠁⠠⠄⣼⡿⠁⠀⠻⢟⣴⣿⣿⠧⠀⠀⠀⠀⠀⠀⠀⠁⠥⠤⡭⠭⣿⣧⣤⠀⠀⠀⠀⠀⠀⠍⠭⡄⠀⠈⠉⠯⡯⡇⠆⠀
⠀⠀⠀⠀⠀⠀⠀⠀⢨⡯⠁⡄⠇⠍⠁⠀⣴⣿⣿⣿⣿⠿⠉⠁⣬⣿⣿⣿⣧⣧⠤⡄⠀⠁⠭⠯⣭⠍⠽⣯⡤⠀⠀⠁⠄⠀⠉⠍⠭⣧⡄⠀⠉⠉⠧⠄
⠀⠀⠀⠀⠀⠀⢀⣤⡟⡁⣛⡗⡃⡀⠀⣓⣿⣯⣀⣀⣀⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⡃⣛⣇⣷⣷⣿⣿⣦⣄⠛⡂⠀⠀⡉⣃⣄⠀⠛⠛⣿⣇⣄⡀⠀⠀
⠀⠀⠀⠀⣀⡴⠟⠂⢂⣆⣶⣷⣶⣗⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡶⡂⡲⣿⣿⣶⡀⠉⠓⡆⡆⠀⠀⡆⠀⠷⡖⣂⡀⠐⠳⣷⡆⠀⠀
⠀⠀⣠⡶⡯⣤⣄⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⡏⠏⠏⠏⠁⠁⠉⠭⢿⣿⣿⠇⠀⠀⠀⠄⠀⠀⡧⠀⠁⠉⠿⡧⡆⠀⠀⠉⠁⠀
⠠⡾⠿⣥⡤⠌⠙⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠉⣉⣿⣿⣯⣿⣯⣯⠏⠋⠧⣤⡬⣿⣧⠀⢿⣿⠀⠀⠀⡅⣥⡅⠀⣿⠀⠀⡄⠀⠉⠛⠇⠄⠀⠀⠀
⠀⠃⣄⠀⠀⣘⣼⣿⣿⣿⣿⣿⣿⣿⡿⠟⣃⣤⣾⠿⠛⠋⠁⠂⣒⣓⣿⣗⣂⠂⣛⣿⣛⣿⠃⠀⣟⠀⠀⡀⣒⠟⣗⠀⡟⠀⠀⣓⣇⡀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠶⣦⠆⠿⠿⣿⣿⣿⡿⢟⣉⣴⠶⠏⠉⠀⠐⠴⣀⣀⣀⡖⣿⣶⣿⠁⣶⣿⣿⠆⠀⣀⠀⠃⠀⡀⡂⡖⠀⠃⠀⡆⠀⠂⡗⠇⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠁⢶⣤⣤⣤⣶⠶⠟⠉⠀⠀⠀⠀⠀⠀⠈⠩⣿⡏⣿⣿⠏⠉⡤⡏⠯⠏⠀⢀⠭⠀⠀⠄⠍⠏⠍⠀⠀⠠⠅⠀⡿⠅⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⡟⣟⡛⣿⠀⣾⡟⠁⠁⠀⡀⠋⠀⠀⡍⡏⠁⠀⠀⠀⠀⠀⠀⠀⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠒⠒⠃⠀⠃⠀⠀⠀⠀⠂⠀⠀⠐⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀

        ██╗     ███████╗██████╗  ██████╗ ██╗  ██╗
        ██║     ╚══███╔╝██╔══██╗██╔═══██╗╚██╗██╔╝
        ██║       ███╔╝ ██████╔╝██║   ██║ ╚███╔╝ 
        ██║      ███╔╝  ██╔══██╗██║   ██║ ██╔██╗ 
        ███████╗███████╗██████╔╝╚██████╔╝██╔╝ ██╗
        ╚══════╝╚══════╝╚═════╝  ╚═════╝ ╚═╝  ╚═╝
  
                LazaroBox.nvim
               Signal over noise.
       ]],
				keys = {
					{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.picker.files()" },
					{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
					{ icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.picker.grep()" },
					{ icon = " ", key = "k", desc = "Keymaps", action = ":Keymaps" },
					{ icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.picker.recent()" },
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.picker.files({cwd = vim.fn.stdpath('config')})",
					},
					{ icon = " ", key = "p", desc = "Projects", action = ":lua Snacks.picker.projects()" },
					{ icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
					{ icon = " ", key = "m", desc = "Mason", action = ":Mason" },
					{
						icon = " ",
						key = "h",
						desc = "Harpoon",
						action = ":lua require('harpoon').ui:toggle_quick_menu(require('harpoon'):list())",
					},
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "recent_files", limit = 5, padding = 1, title = "Recent Files", icon = " " },
				{ section = "projects", limit = 5, padding = 1, title = "Projects", icon = " " },
				{ section = "startup" },
			},
		},
		explorer = { enabled = true },
		indent = { enabled = true },
		input = { enabled = true },
		picker = {
			enabled = true,
			sources = {
				-- Dotfiles visible; gitignored files stay hidden except env files
				explorer = { hidden = true, include = { ".env*" } },
				-- The files picker has no `include`, so show ignored files and drop the noise
				files = {
					hidden = true,
					ignored = true,
					exclude = { ".git", "node_modules", "dist", "build", "target", ".venv", "__pycache__" },
				},
				grep = { hidden = true },
			},
		},
		notifier = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
		rename = { enabled = true },
		image = {
			enabled = true,
			force = true, -- intenta renderizar aunque el terminal le cueste
			doc = {
				enabled = true,
				inline = true, -- Imágenes inline para WezTerm
				float = true,
				max_width = 180,
				max_height = 40,
			},
		},
	},
	keys = {
		-- Top Pickers & Explorer
		{
			"<leader><space>",
			function()
				Snacks.picker.smart()
			end,
			desc = "Smart Find Files",
		},
		{
			"<leader>,",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>/",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>:",
			function()
				Snacks.picker.command_history()
			end,
			desc = "Command History",
		},
		{
			"<leader>n",
			function()
				Snacks.picker.notifications()
			end,
			desc = "Notification History",
		},
		{
			"<leader>e",
			function()
				Snacks.explorer()
			end,
			desc = "File Explorer",
		},
		-- find
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>fc",
			function()
				Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Find Config File",
		},
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.git_files()
			end,
			desc = "Find Git Files",
		},
		{
			"<leader>fp",
			function()
				Snacks.picker.projects()
			end,
			desc = "Projects",
		},
		{
			"<leader>fr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Recent",
		},
		-- GitHub pickers. Fugitive owns <leader>g for local Git commands.
		{
			"<leader>Gi",
			function()
				Snacks.picker.gh_issue()
			end,
			desc = "GitHub Issues (open)",
		},
		{
			"<leader>Ga",
			function()
				Snacks.picker.gh_issue({ state = "all" })
			end,
			desc = "GitHub Issues (all)",
		},
		{
			"<leader>Gp",
			function()
				Snacks.picker.gh_pr()
			end,
			desc = "GitHub Pull Requests (open)",
		},
		{
			"<leader>GP",
			function()
				Snacks.picker.gh_pr({ state = "all" })
			end,
			desc = "GitHub Pull Requests (all)",
		},
		-- Grep
		{
			"<leader>sb",
			function()
				Snacks.picker.lines()
			end,
			desc = "Buffer Lines",
		},
		{
			"<leader>sB",
			function()
				Snacks.picker.grep_buffers()
			end,
			desc = "Grep Open Buffers",
		},
		{
			"<leader>sg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>sw",
			function()
				Snacks.picker.grep_word()
			end,
			desc = "Visual selection or word",
			mode = { "n", "x" },
		},

		-- LSP symbols: search by symbol rather than by text, so the results
		-- carry their kind (function, class, method) and skip comments.
		{
			"<leader>ss",
			function()
				Snacks.picker.lsp_symbols()
			end,
			desc = "Symbols in file",
		},
		{
			"<leader>sS",
			function()
				Snacks.picker.lsp_workspace_symbols()
			end,
			desc = "Symbols in project",
		},
	},
}
