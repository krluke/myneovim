-- Debugging: DAP core, UI, virtual text, and debug adapters.
vim.pack.add {
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/rcarriga/nvim-dap-ui',
  'https://github.com/nvim-neotest/nvim-nio',
  'https://github.com/theHamsta/nvim-dap-virtual-text',
  'https://github.com/jay-babu/mason-nvim-dap.nvim',
}

local dap = require 'dap'
local dapui = require 'dapui'

require('mason-nvim-dap').setup {
  ensure_installed = {
    'python', -- debugpy
    'codelldb', -- Rust / C / C++
    'delve', -- Go
  },
  automatic_installation = false,
  handlers = {},
}

dapui.setup {
  icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
}

require('nvim-dap-virtual-text').setup {}

dap.listeners.after.event_initialized['dapui_config'] = function() dapui.open() end
dap.listeners.before.event_terminated['dapui_config'] = function() dapui.close() end
dap.listeners.before.event_exited['dapui_config'] = function() dapui.close() end

local map = vim.keymap.set

map('n', '<F5>', function() dap.continue() end, { desc = 'Debug: Start/Continue' })
map('n', '<leader>db', function() dap.toggle_breakpoint() end, { desc = 'Debug: Toggle Breakpoint' })
map('n', '<leader>dB', function() dap.set_breakpoint(vim.fn.input 'Breakpoint condition: ') end, { desc = 'Debug: Set Conditional Breakpoint' })
map('n', '<leader>dc', function() dap.continue() end, { desc = 'Debug: Start/Continue' })
map('n', '<leader>di', function() dap.step_into() end, { desc = 'Debug: Step Into' })
map('n', '<leader>dO', function() dap.step_over() end, { desc = 'Debug: Step Over' })
map('n', '<leader>do', function() dap.step_out() end, { desc = 'Debug: Step Out' })
map('n', '<leader>dr', function() dap.repl.open() end, { desc = 'Debug: Open REPL' })
map('n', '<leader>dt', function() dap.terminate() end, { desc = 'Debug: Terminate' })
map('n', '<leader>du', function() dapui.toggle() end, { desc = 'Debug: Toggle DAP UI' })
