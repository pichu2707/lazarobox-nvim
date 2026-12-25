return {
  'akinsho/toggleterm.nvim',
  version = "*",
  config = function()
    require("toggleterm").setup({
      -- Bottom panel like VS Code: about a third of the screen height
      size = function(term)
        if term.direction == 'horizontal' then
          return math.floor(vim.o.lines * 0.3)
        end
        return math.floor(vim.o.columns * 0.4)
      end,
      open_mapping = [[<C-t>]],
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      terminal_mappings = true,
      persist_size = true,
      direction = 'horizontal',
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = 'curved',
        winblend = 0,
        highlights = {
          border = "Normal",
          background = "Normal",
        }
      }
    })

    -- Keymaps
    vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "Terminal: mostrar u ocultar" })
    vim.keymap.set("n", "<leader>tq", "<cmd>ToggleTerm<cr>", { desc = "Terminal: mostrar u ocultar (igual que tt)" })

    -- Terminal mode shortcuts
    vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], { desc = "Terminal: salir al modo normal" })
    vim.keymap.set("t", "<C-t>", "<cmd>ToggleTerm<cr>", { desc = "Terminal: mostrar u ocultar" })
    vim.keymap.set("t", "<C-q>", "<cmd>ToggleTerm<cr>", { desc = "Terminal: ocultar (Ctrl+Q)" })

    -- Resize the current window; persist_size keeps the terminal height between toggles
    vim.keymap.set({ "n", "t" }, "<C-Up>", "<cmd>resize +2<cr>", { desc = "Ventanas: aumentar altura" })
    vim.keymap.set({ "n", "t" }, "<C-Down>", "<cmd>resize -2<cr>", { desc = "Ventanas: reducir altura" })

    -- Navigation in terminal mode
    vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], { desc = "Terminal: ir a la ventana izquierda" })
    vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], { desc = "Terminal: ir a la ventana inferior" })
    vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], { desc = "Terminal: ir a la ventana superior" })
    vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], { desc = "Terminal: ir a la ventana derecha" })
  end,
}