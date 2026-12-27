-- Delete buffers without breaking the window layout.
-- Adapted from folke/snacks.nvim's bufdelete (MIT).
-- Unlike :bdelete / nvim_buf_delete, windows showing the deleted buffer are
-- replaced with another buffer (alternate first, then most recently used)
-- instead of being closed.

local M = {}

---@param opts? number|{ buf?: number, force?: boolean, filter?: fun(buf: number): boolean, wipe?: boolean }
local function delete(opts)
  opts = opts or {}
  if type(opts) == 'number' then
    opts = { buf = opts }
  elseif type(opts) == 'function' then
    opts = { filter = opts }
  end

  if type(opts.filter) == 'function' then
    for _, b in ipairs(vim.tbl_filter(opts.filter, vim.api.nvim_list_bufs())) do
      if vim.bo[b].buflisted then
        delete(vim.tbl_extend('force', {}, opts, { buf = b, filter = false }))
      end
    end
    return
  end

  local buf = opts.buf or 0
  buf = buf == 0 and vim.api.nvim_get_current_buf() or buf
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end

  -- Ask before throwing away unsaved changes (Yes / No / Cancel).
  if vim.bo[buf].modified and not opts.force then
    local ok, choice = pcall(
      vim.fn.confirm,
      ('Save changes to %q?'):format(vim.fn.bufname(buf)),
      '&Yes\n&No\n&Cancel'
    )
    if not ok or choice == 0 or choice == 3 then
      return
    elseif choice == 1 then
      vim.api.nvim_buf_call(buf, function()
        vim.cmd.write()
      end)
    end
  end

  -- Pick the most recently used listed buffer other than the one being deleted.
  local info = vim.tbl_filter(function(b)
    return b.bufnr ~= buf
  end, vim.fn.getbufinfo { buflisted = 1 })
  table.sort(info, function(a, b)
    return a.lastused > b.lastused
  end)
  local new_buf = info[1] and info[1].bufnr or vim.api.nvim_create_buf(true, false)

  -- Put another buffer into every window showing the one being deleted.
  -- Prefer the window's own alternate buffer when it is a normal listed buffer.
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    local win_buf = vim.api.nvim_win_call(win, function()
      local alt = vim.fn.bufnr('#')
      if alt > 0 and alt ~= buf and vim.bo[alt].buflisted and vim.bo[alt].buftype == '' then
        return alt
      end
      return new_buf
    end)
    vim.api.nvim_win_set_buf(win, win_buf)
  end

  if vim.api.nvim_buf_is_valid(buf) then
    local ei = vim.o.eventignore
    vim.o.eventignore = 'DiagnosticChanged'
    pcall(vim.cmd, (opts.wipe and 'bwipeout! ' or 'bdelete! ') .. buf)
    vim.o.eventignore = ei
  end
end

---@param opts? number|table
function M.delete(opts) return delete(opts) end

--- Delete every listed buffer except the current one.
function M.other()
  delete(function(b) return b ~= vim.api.nvim_get_current_buf() end)
end

--- Delete every listed buffer that is not shown in a window.
function M.invisible()
  delete(function(b) return vim.fn.bufwinnr(b) == -1 end)
end

return setmetatable(M, {
  __call = function(_, opts) return delete(opts) end,
})
