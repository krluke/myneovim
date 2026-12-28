-- Session management: automatically save the current session on exit and
-- restore it later.
vim.pack.add { 'https://github.com/folke/persistence.nvim' }

require('persistence').setup {
  dir = vim.fn.stdpath 'state' .. '/sessions/',
  need = 1,
  branch = true,
}

local map = vim.keymap.set

map('n', '<leader>qs', function() require('persistence').load() end, { desc = 'Restore Session' })
map('n', '<leader>qS', function() require('persistence').select() end, { desc = 'Select Session' })
map('n', '<leader>ql', function() require('persistence').load { last = true } end, { desc = 'Restore Last Session' })
map('n', '<leader>qd', function() require('persistence').stop() end, { desc = "Don't Save Current Session" })
