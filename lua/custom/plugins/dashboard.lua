-- Dashboard: start screen shown when Neovim opens without files.
vim.pack.add { 'https://github.com/nvimdev/dashboard-nvim' }

local config_dir = vim.fn.stdpath 'config'

require('dashboard').setup {
  theme = 'doom',
  -- Leave the global statusline and bufferline settings untouched so the
  -- dashboard cannot leave them hidden after its buffer is replaced.
  hide = {
    statusline = false,
    tabline = false,
    winbar = false,
  },
  config = {
    vertical_center = true,
    header = {
      '',
      '',
      '███╗   ███╗██╗██╗   ██╗ █████╗ ██████╗ ██╗██╗   ██╗██╗███╗   ███╗',
      '████╗ ████║██║╚██╗ ██╔╝██╔══██╗██╔══██╗██║██║   ██║██║████╗ ████║',
      '██╔████╔██║██║ ╚████╔╝ ███████║██████╔╝██║██║   ██║██║██╔████╔██║',
      '██║╚██╔╝██║██║  ╚██╔╝  ██╔══██║██╔══██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║',
      '██║ ╚═╝ ██║██║   ██║   ██║  ██║██████╔╝██║ ╚████╔╝ ██║██║ ╚═╝ ██║',
      '╚═╝     ╚═╝╚═╝   ╚═╝   ╚═╝  ╚═╝╚═════╝ ╚═╝  ╚═══╝  ╚═╝╚═╝     ╚═╝',
      '',
    },
    center = {
      {
        icon = ' ',
        icon_hl = 'DashboardIcon',
        desc = 'Find File     ',
        desc_hl = 'DashboardDesc',
        key = 'f',
        key_hl = 'DashboardKey',
        action = 'Telescope find_files',
      },
      {
        icon = ' ',
        icon_hl = 'DashboardIcon',
        desc = 'Recent Files  ',
        desc_hl = 'DashboardDesc',
        key = 'r',
        key_hl = 'DashboardKey',
        action = 'Telescope oldfiles',
      },
      {
        icon = ' ',
        icon_hl = 'DashboardIcon',
        desc = 'New File      ',
        desc_hl = 'DashboardDesc',
        key = 'n',
        key_hl = 'DashboardKey',
        action = 'enew | startinsert',
      },
      {
        icon = ' ',
        icon_hl = 'DashboardIcon',
        desc = 'Git Status    ',
        desc_hl = 'DashboardDesc',
        key = 'g',
        key_hl = 'DashboardKey',
        action = 'Telescope git_status',
      },
      {
        icon = ' ',
        icon_hl = 'DashboardIcon',
        desc = 'Config Files  ',
        desc_hl = 'DashboardDesc',
        key = 'c',
        key_hl = 'DashboardKey',
        action = 'Telescope find_files cwd=' .. config_dir,
      },
      {
        icon = ' ',
        icon_hl = 'DashboardIcon',
        desc = 'Quit          ',
        desc_hl = 'DashboardDesc',
        key = 'q',
        key_hl = 'DashboardKey',
        action = 'qa',
      },
    },
    footer = {
      '  Press a shortcut key to get started.',
    },
  },
}
