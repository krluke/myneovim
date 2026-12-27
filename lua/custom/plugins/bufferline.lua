-- Bufferline: LazyVim-style buffer bar at the top of the screen.
vim.pack.add { 'https://github.com/akinsho/bufferline.nvim' }

local function bufdelete(buf)
  local ok, err = pcall(vim.api.nvim_buf_delete, buf, { force = false })
  if not ok then vim.notify(tostring(err), vim.log.levels.WARN) end
end

require('bufferline').setup {
  options = {
    mode = 'buffers',
    diagnostics = 'nvim_lsp',
    always_show_bufferline = false,
    close_command = bufdelete,
    right_mouse_command = bufdelete,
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
