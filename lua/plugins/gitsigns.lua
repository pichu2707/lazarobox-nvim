return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add = { text = "+" },
      change = { text = "~" },
      delete = { text = "_" },
      topdelete = { text = "‾" },
      changedelete = { text = "~" },
    },
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      local function map(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end

      -- Navigation entre hunks
      map("n", "]h", gs.next_hunk, "Git: siguiente cambio (hunk)")
      map("n", "[h", gs.prev_hunk, "Git: cambio anterior (hunk)")

      -- Actions sobre hunks
      map("n", "<leader>hs", gs.stage_hunk, "Git: preparar el cambio (stage)")
      map("n", "<leader>hr", gs.reset_hunk, "Git: descartar el cambio")
      map("v", "<leader>hs", function()
        gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "Git: preparar el cambio (stage)")
      map("v", "<leader>hr", function()
        gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "Git: descartar el cambio")

      map("n", "<leader>hS", gs.stage_buffer, "Git: preparar todo el archivo")
      map("n", "<leader>hR", gs.reset_buffer, "Git: descartar los cambios del archivo")
      map("n", "<leader>hu", gs.undo_stage_hunk, "Git: deshacer el último stage")

      -- Preview y diff
      map("n", "<leader>hP", gs.preview_hunk, "Git: previsualizar el cambio")
      map("n", "<leader>hd", gs.diffthis, "Git: diff contra el índice")
     map("n", "<leader>hD", function()
        gs.diffthis("~")
      end, "Git: diff contra el commit anterior")

      -- Blame
      map("n", "<leader>hb", function()
        gs.blame_line({ full = true })
      end, "Git: autor de la línea (blame)")
      map("n", "<leader>htb", gs.toggle_current_line_blame, "Git: mostrar u ocultar blame en línea")

      -- Toggle features
      map("n", "<leader>htd", gs.toggle_deleted, "Git: mostrar u ocultar líneas borradas")
    end,
  },
}
