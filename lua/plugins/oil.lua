return {
  'stevearc/oil.nvim',
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("oil").setup({
      default_file_explorer = true,  -- Reemplazar netrw por defecto
      columns = {
        "icon",
        "permissions",
        "size",
      },
      view_options = {
        show_hidden = true,
      },
      -- Confirmar operaciones destructivas
      delete_to_trash = true,
      skip_confirm_for_simple_edits = false,
      keymaps = {
        ["g?"] = "actions.show_help",
        ["<CR>"] = "actions.select",
        ["<C-v>"] = "actions.select_vsplit",
        ["<C-x>"] = "actions.select_split",
        ["<C-t>"] = "actions.select_tab",
        ["<C-p>"] = "actions.preview",
        ["<C-c>"] = "actions.close",
        ["<C-r>"] = "actions.refresh",
        ["-"] = "actions.parent",
        ["_"] = "actions.open_cwd",
        ["`"] = "actions.cd",
        ["~"] = "actions.tcd",
        ["gs"] = "actions.change_sort",
        ["gx"] = "actions.open_external",
        ["g."] = "actions.toggle_hidden",
        ["g\\"] = "actions.toggle_trash",
      },
    })

    -- Keymaps globales
    vim.keymap.set("n", "<leader>o", "<cmd>Oil<cr>", { desc = "Archivos: abrir Oil (editar carpeta como texto)" })
    vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Archivos: abrir la carpeta del archivo (Oil)" })

    -- Info útil para el usuario
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "oil",
      callback = function()
        vim.notify("Edita la lista como texto (renombrar, dd para borrar) y guarda con :w | <CR> abre | '-' sube | g? ayuda", vim.log.levels.INFO, { title = "Oil" })
      end,
      once = true,
    })
  end,
}
