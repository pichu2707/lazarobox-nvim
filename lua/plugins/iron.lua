return {
  'Vigemus/iron.nvim',
  config = function()
    local iron = require('iron.core')

    iron.setup {
      config = {
        -- Whether a repl should be discarded or not
        scratch_repl = true,
        -- Your repl definitions come here
        repl_definition = {
          javascript = {
            command = {"node"}
          },
          python = {
            command = {"python3"}
          },
          typescript = {
            command = {"ts-node"}
          }
        },
        -- How the repl window will be displayed
        -- See below for more information
        repl_open_cmd = require('iron.view').right(50),
      },
      -- Iron doesn't set keymaps by default anymore.
      -- You can set them here or manually add keymaps to your config
      keymaps = {
        send_motion = "<space>sc",
        visual_send = "<space>sc",
        send_file = "<space>sf",
        send_line = "<space>sl",
        send_mark = "<space>sm",
        send_paragraph = "<space>sp",
        send_until_cursor = "<space>su",
        cr = "<space>s<cr>",
        interrupt = "<space>s<space>",
        exit = "<space>sq",
        clear = "<space>cl",
      },
      -- If the highlight is on, you can change how it looks
      -- For the available options, check nvim_set_hl
      highlight = {
        italic = true
      },
      ignore_blank_lines = true, -- ignore blank lines when sending visual select lines
    }

    -- Custom keymaps para JavaScript específicamente
    -- iron names its own maps iron_repl_* with no option to change it: rewrite
    -- only the description and keep each mapping as iron defined it
    for _, map in ipairs({
      { 'n', 'sc', 'REPL: enviar movimiento' },
      { 'v', 'sc', 'REPL: enviar selección' },
      { 'n', 'sf', 'REPL: enviar archivo completo' },
      { 'n', 'sl', 'REPL: enviar línea' },
      { 'n', 'sm', 'REPL: reenviar el último bloque' },
      { 'n', 'sp', 'REPL: enviar párrafo' },
      { 'n', 'su', 'REPL: enviar desde el inicio hasta el cursor' },
      { 'n', 's<cr>', 'REPL: mandar Enter' },
      { 'n', 's<space>', 'REPL: interrumpir (Ctrl+C)' },
      { 'n', 'sq', 'REPL: cerrar' },
      { 'n', 'cl', 'REPL: limpiar pantalla' },
    }) do
      local mode, suffix, desc = unpack(map)
      local current = vim.fn.maparg('<space>' .. suffix, mode, false, true)
      if current.lhs then
        current.desc = desc
        vim.fn.mapset(current)
      end
    end

    vim.keymap.set('n', '<leader>js', ':IronRepl javascript<CR>', { desc = 'REPL: abrir JavaScript (node)' })
    vim.keymap.set('n', '<leader>py', ':IronRepl python<CR>', { desc = 'REPL: abrir Python' })
    vim.keymap.set('n', '<leader>ts', ':IronRepl typescript<CR>', { desc = 'REPL: abrir TypeScript (ts-node)' })
    vim.keymap.set('n', '<leader>ir', ':IronRestart<CR>', { desc = 'REPL: reiniciar' })
    vim.keymap.set('n', '<leader>ih', ':IronHide<CR>', { desc = 'REPL: ocultar' })
  end,
}