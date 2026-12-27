-- Terminal: bottom split terminal toggled with Ctrl+/ (see custom.keymaps).
vim.pack.add { 'https://github.com/akinsho/toggleterm.nvim' }

local M = {}

-- A real editing window, as opposed to sidebars, floats, help, quickfix, or
-- terminal windows.
local function is_editor_window(win)
  if type(win) ~= 'number' or not vim.api.nvim_win_is_valid(win) then return false end
  local buf = vim.api.nvim_win_get_buf(win)
  return vim.bo[buf].buftype == '' and vim.bo[buf].filetype ~= 'neo-tree'
end

-- Prefer the current editing window. If focus is on a sidebar or terminal,
-- fall back to the previous window and then to any editing window.
local function find_editor_window()
  local current = vim.api.nvim_get_current_win()
  if is_editor_window(current) then return current end

  local alternate = vim.fn.win_getid(vim.fn.winnr '#')
  if is_editor_window(alternate) then return alternate end

  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if is_editor_window(win) then return win end
  end

  return current
end

-- Window the horizontal terminal should be docked beneath.
local dock_target

local function dock_terminal(term)
  if term.direction ~= 'horizontal' or not term.window or not vim.api.nvim_win_is_valid(term.window) then return end

  local target = dock_target
  dock_target = nil
  if not is_editor_window(target) then target = find_editor_window() end

  if is_editor_window(target) and target ~= term.window then
    -- ToggleTerm creates horizontal splits with `botright split`, which spans
    -- the full width of the screen. Move the terminal below the editing window
    -- instead, so a left sidebar such as neo-tree keeps its full height.
    vim.fn.win_splitmove(term.window, target, { vertical = 0, rightbelow = 1 })
  end
end

require('toggleterm').setup {
  size = 15,
  direction = 'horizontal',
  shade_terminals = false,
  start_in_insert = true,
  persist_size = true,
  persist_mode = true,
  close_on_exit = true,
  auto_scroll = true,
  on_open = dock_terminal,
}

function M.is_open() return select(1, require('toggleterm.ui').find_open_windows()) end

-- The editing window to split or dock against, or nil if none exists.
function M.editor_window()
  local win = find_editor_window()
  if is_editor_window(win) then return win end
end

function M.toggle(count)
  local toggleterm = require 'toggleterm'

  -- When opening from a sidebar or terminal, target the editing window so the
  -- split is created in the right column and closing returns focus there.
  if not M.is_open() then
    dock_target = find_editor_window()
    if dock_target ~= vim.api.nvim_get_current_win() then vim.api.nvim_set_current_win(dock_target) end
  end

  if count and count > 0 then
    toggleterm.toggle(count)
  else
    toggleterm.toggle()
  end
end

return M
