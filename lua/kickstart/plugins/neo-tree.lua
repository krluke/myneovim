-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  -- Never hijack side panels when opening a file from neo-tree.
  open_files_do_not_replace_types = { 'terminal', 'Trouble', 'trouble', 'qf', 'Outline', 'edgy' },
  window = {
    -- If the terminal was opened first, split only the editing window so the
    -- terminal keeps the full-width bottom half of the screen. Otherwise open
    -- neo-tree as a full-height left sidebar.
    relative = function()
      local terminal = require 'custom.plugins.terminal'
      if terminal.is_open() then
        local editor = terminal.editor_window()
        if editor then return { type = 'win', winid = editor } end
      end
      return 'editor'
    end,
  },
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
}
