-- Indent guides for indented blocks and the current scope.
vim.pack.add { 'https://github.com/lukas-reineke/indent-blankline.nvim' }

require('ibl').setup {
  indent = { char = '▎' },
  scope = {
    enabled = true,
    char = '▎',
    show_start = false,
    show_end = false,
  },
  exclude = {
    filetypes = {
      'dashboard',
      'neo-tree',
      'Trouble',
      'trouble',
      'toggleterm',
      'lazy',
      'mason',
    },
  },
}
