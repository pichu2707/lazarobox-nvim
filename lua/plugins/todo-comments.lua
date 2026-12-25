-- Highlight annotated comments (TODO, FIX, URGENT, NOTE, INFO...) with a color
-- per urgency level, using the lazarobox palette.
local c = require("lazarobox.palette").colors

return {
  "folke/todo-comments.nvim",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "TodoTelescope", "TodoQuickFix", "TodoLocList" },
  opts = {
    -- Nerd Font glyphs as escapes so editors cannot strip the private-use characters
    keywords = {
      FIX = { icon = "\u{f188} ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE", "URGENT" } },
      TODO = { icon = "\u{f00c} ", color = "info" },
      HACK = { icon = "\u{f490} ", color = "warning" },
      WARN = { icon = "\u{f071} ", color = "warning", alt = { "WARNING", "XXX" } },
      PERF = { icon = "\u{f0e7} ", color = "perf", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
      NOTE = { icon = "\u{f0eb} ", color = "hint", alt = { "INFO" } },
      TEST = { icon = "\u{f0c3} ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
    },
    colors = {
      error = { "DiagnosticError", c.rose },
      warning = { "DiagnosticWarn", c.yellow },
      info = { c.blue },
      hint = { c.mint },
      perf = { c.violet },
      test = { c.orchid },
      default = { c.lavender },
    },
  },
  keys = {
    { "]t", function() require("todo-comments").jump_next() end, desc = "Comentarios: TODO siguiente" },
    { "[t", function() require("todo-comments").jump_prev() end, desc = "Comentarios: TODO anterior" },
    { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Buscar: comentarios TODO" },
    { "<leader>fT", "<cmd>TodoTelescope keywords=FIX,FIXME,BUG,URGENT<cr>", desc = "Buscar: comentarios urgentes (FIX, BUG)" },
  },
}
