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

		set(nx, "<C-n>", function() mc.matchAddCursor(1) end, { desc = "Multicursor: Add next match" })

		set(nx, "<leader>Mn", function() mc.matchAddCursor(1) end, { desc = "Add next match" })
		set(nx, "<leader>MN", function() mc.matchAddCursor(-1) end, { desc = "Add previous match" })
		set(nx, "<leader>Ms", function() mc.matchSkipCursor(1) end, { desc = "Skip next match" })
		set(nx, "<leader>MS", function() mc.matchSkipCursor(-1) end, { desc = "Skip previous match" })
		set(nx, "<leader>Ma", mc.matchAllAddCursors, { desc = "Add cursor on all matches" })
		set(nx, "<leader>Mj", function() mc.lineAddCursor(1) end, { desc = "Add cursor below" })
		set(nx, "<leader>Mk", function() mc.lineAddCursor(-1) end, { desc = "Add cursor above" })
		set(nx, "<leader>Mt", mc.toggleCursor, { desc = "Toggle cursor" })

		set("n", "<C-LeftMouse>", mc.handleMouse, { desc = "Multicursor: Toggle cursor" })
		set("n", "<C-LeftDrag>", mc.handleMouseDrag)
		set("n", "<C-LeftRelease>", mc.handleMouseRelease)

		-- Only active while there are multiple cursors.
		mc.addKeymapLayer(function(layerSet)
			layerSet(nx, "<Left>", mc.prevCursor)
			layerSet(nx, "<Right>", mc.nextCursor)
			layerSet(nx, "<leader>Mx", mc.deleteCursor)
			layerSet("n", "<Esc>", function()
				if not mc.cursorsEnabled() then
					mc.enableCursors()
				else
					mc.clearCursors()
				end
			end)
		end)
	end,
}
