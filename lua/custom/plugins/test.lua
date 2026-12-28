-- Testing: Neotest with Python (pytest/unittest) and Vitest adapters.
vim.pack.add {
  'https://github.com/nvim-neotest/neotest',
  'https://github.com/nvim-neotest/nvim-nio',
  'https://github.com/nvim-neotest/neotest-python',
  'https://github.com/marilari88/neotest-vitest',
}

require('neotest').setup {
  adapters = {
    require 'neotest-python' { dap = { justMyCode = false } },
    require 'neotest-vitest' {
      filter_dir = function(name) return name ~= 'node_modules' end,
    },
  },
}

local neotest = require 'neotest'
local map = vim.keymap.set

map('n', '<leader>tt', function() neotest.run.run() end, { desc = 'Test: Run Nearest' })
map('n', '<leader>tT', function() neotest.run.run(vim.fn.expand '%') end, { desc = 'Test: Run File' })
map('n', '<leader>tl', function() neotest.run.run_last() end, { desc = 'Test: Run Last' })
map('n', '<leader>ts', function() neotest.summary.toggle() end, { desc = 'Test: Toggle Summary' })
map('n', '<leader>to', function() neotest.output.open { enter = true } end, { desc = 'Test: Show Output' })
map('n', '<leader>tO', function() neotest.output_panel.toggle() end, { desc = 'Test: Toggle Output Panel' })
map('n', '<leader>tS', function() neotest.run.stop() end, { desc = 'Test: Stop' })
map('n', '<leader>td', function() neotest.run.run { strategy = 'dap' } end, { desc = 'Test: Debug Nearest' })
