-- Database client inside Neovim (SQLite, PostgreSQL, MariaDB, MySQL).
--   <leader>Du   toggle the DBUI drawer
--   <leader>Df   find the DBUI buffer for the current file
--   <leader>Da   add a connection
-- Connection URLs: sqlite:/path/db.sqlite, postgresql://user:pw@host/db,
-- mysql://user:pw@host/db, mariadb://user:pw@host/db
return {
	"kristijanhusak/vim-dadbod-ui",
	dependencies = {
		{ "tpope/vim-dadbod", lazy = true, cmd = "DB" },
		{ "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
	},
	cmd = {
		"DBUI",
		"DBUIToggle",
		"DBUIAddConnection",
		"DBUIFindBuffer",
	},
	keys = {
		{ "<leader>Du", "<cmd>DBUIToggle<cr>", desc = "Base de datos: mostrar u ocultar panel" },
		{ "<leader>Df", "<cmd>DBUIFindBuffer<cr>", desc = "Base de datos: localizar este archivo en el panel" },
		{ "<leader>Da", "<cmd>DBUIAddConnection<cr>", desc = "Base de datos: añadir conexión" },
	},
	init = function()
		vim.g.db_ui_use_nerd_fonts = 1
		-- Keep saved queries and connections out of the git repo
		vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"
		-- Safer default: never run a query implicitly when saving the buffer
		vim.g.db_ui_execute_on_save = 0
	end,
}
