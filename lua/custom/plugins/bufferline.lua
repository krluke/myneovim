-- Bufferline: LazyVim-style buffer bar at the top of the screen.
vim.pack.add { 'https://github.com/akinsho/bufferline.nvim' }

local bufdelete = require('custom.bufdelete')

require('bufferline').setup {
  options = {
    mode = 'buffers',
    diagnostics = 'nvim_lsp',
    always_show_bufferline = false,
    close_command = function(buf) bufdelete(buf) end,
    right_mouse_command = function(buf) bufdelete(buf) end,
    offsets = {
      {
        filetype = 'neo-tree',
        text = 'Neo-tree',
        highlight = 'Directory',
        text_align = 'left',
      },
    },
  },
}
