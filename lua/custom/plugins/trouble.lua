-- Trouble: LazyVim-style diagnostics / symbols / quickfix list.
vim.pack.add { 'https://github.com/folke/trouble.nvim' }

require('trouble').setup {
  modes = {
    lsp = {
      win = { position = 'right' },
    },
  },
}
