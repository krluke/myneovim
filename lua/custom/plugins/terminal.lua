-- Terminal: bottom split terminal toggled with Ctrl+/ (see custom.keymaps).
vim.pack.add { 'https://github.com/akinsho/toggleterm.nvim' }

require('toggleterm').setup {
  size = 15,
  direction = 'horizontal',
  shade_terminals = false,
  start_in_insert = true,
  persist_size = true,
  persist_mode = true,
  close_on_exit = true,
  auto_scroll = true,
}
