-- Highlight annotated comments (TODO, FIX, URGENT, NOTE, INFO...) with a color
-- per urgency level, using the lazarobox palette.
local c = require("lazarobox.palette").colors

return {
  "folke/todo-comments.nvim",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "TodoTelescope", "TodoQuickFix", "TodoLocList" },
  opts = {
    keywords = {
      FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE", "URGENT" } },
      TODO = { icon = " ", color = "info" },
      HACK = { icon = " ", color = "warning" },
      WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
      PERF = { icon = " ", color = "perf", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
      NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
      TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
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
    { "]t", function() require("todo-comments").jump_next() end, desc = "Next todo comment" },
    { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous todo comment" },
    { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find: Todo comments" },
    { "<leader>fT", "<cmd>TodoTelescope keywords=FIX,FIXME,BUG,URGENT<cr>", desc = "Find: Urgent comments" },
  },
}
