return {
  "tpope/vim-fugitive",
  config = function()
    -- Keymaps básicos de Git
    vim.keymap.set("n", "<leader>gs", ":Git<CR>", { desc = "Git: estado" })
    vim.keymap.set("n", "<leader>gc", ":Git commit<CR>", { desc = "Git: commit" })
    vim.keymap.set("n", "<leader>gca", ":Git commit --amend<CR>", { desc = "Git: corregir el último commit (amend)" })

    -- Push y Pull
    vim.keymap.set("n", "<leader>gp", ":Git push<CR>", { desc = "Git: subir (push)" })
    vim.keymap.set("n", "<leader>gP", ":Git pull<CR>", { desc = "Git: traer y fusionar (pull)" })
    vim.keymap.set("n", "<leader>gf", ":Git fetch<CR>", { desc = "Git: descargar (fetch)" })

    -- Diff y Blame
    vim.keymap.set("n", "<leader>gd", ":Gdiffsplit<CR>", { desc = "Git: diff del archivo en split" })
    vim.keymap.set("n", "<leader>gb", ":Git blame<CR>", { desc = "Git: autor de cada línea (blame)" })

    -- Log
    vim.keymap.set("n", "<leader>gl", ":Git log --oneline<CR>", { desc = "Git: historial resumido" })
    vim.keymap.set("n", "<leader>gL", ":Git log<CR>", { desc = "Git: historial completo" })

    -- Branches
    vim.keymap.set("n", "<leader>gB", ":Git branch<CR>", { desc = "Git: listar ramas" })
    vim.keymap.set("n", "<leader>gco", ":Git checkout ", { desc = "Git: cambiar de rama (completa el nombre)" })

    -- Stage y Add
    vim.keymap.set("n", "<leader>ga", ":Git add %<CR>", { desc = "Git: añadir el archivo actual" })
    vim.keymap.set("n", "<leader>gA", ":Git add .<CR>", { desc = "Git: añadir todo" })

    -- Stash (kept out of <leader>gs* so "Git status" is not shadowed)
    vim.keymap.set("n", "<leader>gz", ":Git stash<CR>", { desc = "Git: guardar cambios en stash" })
    vim.keymap.set("n", "<leader>gZ", ":Git stash pop<CR>", { desc = "Git: recuperar el stash" })

    -- Merge y Rebase
    vim.keymap.set("n", "<leader>gm", ":Git merge ", { desc = "Git: fusionar (completa la rama)" })
    vim.keymap.set("n", "<leader>gr", ":Git rebase ", { desc = "Git: rebase (completa la rama)" })

    -- Abrir en GitHub/Browser
    vim.keymap.set("n", "<leader>go", ":GBrowse<CR>", { desc = "Git: abrir en GitHub" })
    vim.keymap.set("v", "<leader>go", ":GBrowse<CR>", { desc = "Git: abrir en GitHub" })
  end,
}
