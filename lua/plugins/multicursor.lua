-- Multiple cursors (works on Neovim 0.10+).
-- Main keys:
--   <C-n>          add cursor on next match of word/selection
--   <leader>M...   full multicursor menu
--   <C-LeftMouse>  add/remove cursor with the mouse
-- While several cursors are active:
--   <Left>/<Right> switch the main cursor, <Esc> clears all cursors.
return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
	event = "VeryLazy",
	config = function()
		local mc = require("multicursor-nvim")
		mc.setup()

		local set = vim.keymap.set
		local nx = { "n", "x" }

		set(nx, "<C-n>", function() mc.matchAddCursor(1) end, { desc = "Multicursor: añadir en la siguiente coincidencia" })

		set(nx, "<leader>Mn", function() mc.matchAddCursor(1) end, { desc = "Multicursor: añadir en la siguiente coincidencia" })
		set(nx, "<leader>MN", function() mc.matchAddCursor(-1) end, { desc = "Multicursor: añadir en la coincidencia anterior" })
		set(nx, "<leader>Ms", function() mc.matchSkipCursor(1) end, { desc = "Multicursor: saltar la siguiente coincidencia" })
		set(nx, "<leader>MS", function() mc.matchSkipCursor(-1) end, { desc = "Multicursor: saltar la coincidencia anterior" })
		set(nx, "<leader>Ma", mc.matchAllAddCursors, { desc = "Multicursor: cursor en todas las coincidencias" })
		set(nx, "<leader>Mj", function() mc.lineAddCursor(1) end, { desc = "Multicursor: añadir cursor abajo" })
		set(nx, "<leader>Mk", function() mc.lineAddCursor(-1) end, { desc = "Multicursor: añadir cursor arriba" })
		set(nx, "<leader>Mt", mc.toggleCursor, { desc = "Multicursor: poner o quitar cursor" })

		set("n", "<C-LeftMouse>", mc.handleMouse, { desc = "Multicursor: poner o quitar cursor con el ratón" })
		set("n", "<C-LeftDrag>", mc.handleMouseDrag, { desc = "Multicursor: arrastrar con el ratón" })
		set("n", "<C-LeftRelease>", mc.handleMouseRelease, { desc = "Multicursor: soltar el ratón" })

		-- Only active while there are multiple cursors.
		mc.addKeymapLayer(function(layerSet)
			layerSet(nx, "<Left>", mc.prevCursor, { desc = "Multicursor: cursor anterior" })
			layerSet(nx, "<Right>", mc.nextCursor, { desc = "Multicursor: cursor siguiente" })
			layerSet(nx, "<leader>Mx", mc.deleteCursor, { desc = "Multicursor: quitar el cursor actual" })
			layerSet("n", "<Esc>", function()
				if not mc.cursorsEnabled() then
					mc.enableCursors()
				else
					mc.clearCursors()
				end
			end, { desc = "Multicursor: reactivar o quitar cursores" })
		end)
	end,
}
