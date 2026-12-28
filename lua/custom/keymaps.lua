-- LazyVim-style keymap compatibility layer for kickstart.nvim.
-- Kickstart's own keymaps (Section 2, 5, 6, 7 of init.lua) stay in place;
-- this file adds / overrides the LazyVim keys you are used to.

local map = vim.keymap.set

local function telescope()
  return require('telescope.builtin')
end

-- LazyVim searches from the project root by default (falls back to cwd).
local function root_dir()
  return vim.fs.root(0, { '.git' }) or vim.uv.cwd()
end

local bufdelete = require('custom.bufdelete')

-- Switch to the other buffer of the current editing window.
-- Unlike `:e #`, this skips side panels (neo-tree, trouble, quickfix), never
-- creates splits, and ignores the leftover empty [No Name] startup buffer.
local function switch_other_buffer()
  local win = vim.api.nvim_get_current_win()
  local curbuf = vim.api.nvim_get_current_buf()

  -- If focus is in a side panel, act on the main editing window instead.
  if vim.bo[curbuf].buftype ~= '' then
    win = nil
    for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local b = vim.api.nvim_win_get_buf(w)
      if vim.bo[b].buftype == '' and vim.bo[b].filetype ~= 'neo-tree' then
        win = w
        break
      end
    end
    if not win then return end
    vim.api.nvim_set_current_win(win)
    curbuf = vim.api.nvim_get_current_buf()
  end

  local function usable(buf)
    return buf > 0
      and buf ~= curbuf
      and vim.api.nvim_buf_is_valid(buf)
      and vim.bo[buf].buflisted
      and vim.bo[buf].buftype == ''
      -- ignore an untouched unnamed scratch buffer (e.g. initial [No Name])
      and not (vim.api.nvim_buf_get_name(buf) == '' and not vim.bo[buf].modified)
  end

  -- 1) This window's alternate buffer, when it is a real buffer.
  local alt = vim.api.nvim_win_call(win, function() return vim.fn.bufnr('#') end)
  if usable(alt) then
    vim.api.nvim_win_set_buf(win, alt)
    return
  end

  -- 2) Otherwise fall back to the most recently used real buffer.
  local candidates = vim.tbl_filter(function(b)
    return usable(b.bufnr)
  end, vim.fn.getbufinfo { buflisted = 1, bufloaded = 1 })
  table.sort(candidates, function(a, b)
    return a.lastused > b.lastused
  end)
  if candidates[1] then
    vim.api.nvim_win_set_buf(win, candidates[1].bufnr)
  else
    vim.notify('No other buffer', vim.log.levels.INFO)
  end
end

-- Once a real file is focused, remove the leftover empty [No Name] buffer from
-- startup so it doesn't linger in bufferline / buffer pickers / alternate-file.
vim.api.nvim_create_autocmd('BufEnter', {
  group = vim.api.nvim_create_augroup('custom-clean-empty-buffer', { clear = true }),
  callback = function()
    if vim.bo.buftype ~= '' then return end
    local cur = vim.api.nvim_get_current_buf()
    if vim.api.nvim_buf_get_name(cur) == '' then return end
    for _, b in ipairs(vim.api.nvim_list_bufs()) do
      if
        b ~= cur
        and vim.api.nvim_buf_is_valid(b)
        and vim.bo[b].buflisted
        and vim.bo[b].buftype == ''
        and not vim.bo[b].modified
        and vim.api.nvim_buf_get_name(b) == ''
      then
        local lines = vim.api.nvim_buf_get_lines(b, 0, -1, false)
        local is_empty = #lines == 0 or (#lines == 1 and lines[1] == '')
        if is_empty then pcall(vim.api.nvim_buf_delete, b, { force = true }) end
      end
    end
  end,
})

-- ============================================================
-- Find / Buffers / Search (Telescope, LazyVim keys)
-- ============================================================
map('n', '<leader><space>', function() telescope().find_files { cwd = root_dir() } end, { desc = 'Find Files (Root Dir)' })
map('n', '<leader>ff', function() telescope().find_files { cwd = root_dir() } end, { desc = 'Find Files (Root Dir)' })
map('n', '<leader>fF', function() telescope().find_files() end, { desc = 'Find Files (cwd)' })
map('n', '<leader>fb', function()
  telescope().buffers { sort_mru = true, sort_lastused = true, ignore_current_buffer = true }
end, { desc = 'Buffers' })
map('n', '<leader>fr', function() telescope().oldfiles() end, { desc = 'Recent' })
map('n', '<leader>fc', function()
  telescope().find_files { cwd = vim.fn.stdpath 'config', follow = true }
end, { desc = 'Find Config File' })
map('n', '<leader>fg', function() telescope().git_files() end, { desc = 'Find Files (git-files)' })

map('n', '<leader>,', function() telescope().buffers { sort_mru = true, sort_lastused = true } end, { desc = 'Switch Buffer' })
map('n', '<leader>:', function() telescope().command_history() end, { desc = 'Command History' })
map('n', '<leader>/', function() telescope().live_grep { cwd = root_dir() } end, { desc = 'Grep (Root Dir)' })

map('n', '<leader>sb', function() telescope().current_buffer_fuzzy_find() end, { desc = 'Buffer Lines' })
map('n', '<leader>sc', function() telescope().command_history() end, { desc = 'Command History' })
map('n', '<leader>sC', function() telescope().commands() end, { desc = 'Commands' })
map('n', '<leader>s/', function() telescope().search_history() end, { desc = 'Search History' })
map('n', '<leader>sg', function() telescope().live_grep { cwd = root_dir() } end, { desc = 'Grep (Root Dir)' })
map('n', '<leader>sG', function() telescope().live_grep() end, { desc = 'Grep (cwd)' })
map('n', '<leader>ss', function() telescope().lsp_document_symbols() end, { desc = 'Goto Symbol' })
map('n', '<leader>sS', function() telescope().lsp_dynamic_workspace_symbols() end, { desc = 'Goto Symbol (Workspace)' })
map('n', '<leader>sD', function() telescope().diagnostics { bufnr = 0 } end, { desc = 'Buffer Diagnostics' })
map('n', '<leader>s"', function() telescope().registers() end, { desc = 'Registers' })
map('n', '<leader>sm', function() telescope().marks() end, { desc = 'Jump to Mark' })
map('n', '<leader>sj', function() telescope().jumplist() end, { desc = 'Jumplist' })
map('n', '<leader>sq', function() telescope().quickfix() end, { desc = 'Quickfix List' })
map('n', '<leader>sl', function() telescope().loclist() end, { desc = 'Location List' })
map('n', '<leader>so', function() telescope().vim_options() end, { desc = 'Options' })
map('n', '<leader>sH', function() telescope().highlights() end, { desc = 'Search Highlight Groups' })
map('n', '<leader>sR', function() telescope().resume() end, { desc = 'Resume' })

-- ============================================================
-- Explorer (neo-tree, LazyVim keys)
-- ============================================================
local function neotree(opts)
  require('neo-tree.command').execute(vim.tbl_extend('force', { toggle = true }, opts or {}))
end

map('n', '<leader>e', function() neotree { dir = root_dir() } end, { desc = 'Explorer NeoTree (Root Dir)' })
map('n', '<leader>E', function() neotree { dir = vim.uv.cwd() } end, { desc = 'Explorer NeoTree (cwd)' })
map('n', '<leader>fe', function() neotree { dir = root_dir() } end, { desc = 'Explorer NeoTree (Root Dir)' })
map('n', '<leader>fE', function() neotree { dir = vim.uv.cwd() } end, { desc = 'Explorer NeoTree (cwd)' })
map('n', '<leader>ge', function() neotree { source = 'git_status' } end, { desc = 'Git Explorer' })
map('n', '<leader>be', function() neotree { source = 'buffers' } end, { desc = 'Buffer Explorer' })

-- ============================================================
-- Buffers (bufferline, LazyVim keys)
-- ============================================================
map('n', '<leader>bb', switch_other_buffer, { desc = 'Switch to Other Buffer' })
map('n', '<leader>`', switch_other_buffer, { desc = 'Switch to Other Buffer' })
map('n', '<leader>bd', function() bufdelete(0) end, { desc = 'Delete Buffer' })
map('n', '<leader>bD', '<cmd>bdelete<cr>', { desc = 'Delete Buffer and Window' })
map('n', '<leader>bo', function() bufdelete.other() end, { desc = 'Delete Other Buffers' })
map('n', '<leader>bi', function() bufdelete.invisible() end, { desc = 'Delete Invisible Buffers' })
map('n', '<leader>bp', '<cmd>BufferLineTogglePin<cr>', { desc = 'Toggle Pin' })
map('n', '<leader>bP', '<cmd>BufferLineGroupClose ungrouped<cr>', { desc = 'Delete Non-Pinned Buffers' })
map('n', '<leader>br', '<cmd>BufferLineCloseRight<cr>', { desc = 'Delete Buffers to the Right' })
map('n', '<leader>bl', '<cmd>BufferLineCloseLeft<cr>', { desc = 'Delete Buffers to the Left' })
map('n', '<leader>bj', '<cmd>BufferLinePick<cr>', { desc = 'Pick Buffer' })
map('n', '<S-h>', '<cmd>BufferLineCyclePrev<cr>', { desc = 'Prev Buffer' })
map('n', '<S-l>', '<cmd>BufferLineCycleNext<cr>', { desc = 'Next Buffer' })
map('n', '[b', '<cmd>BufferLineCyclePrev<cr>', { desc = 'Prev Buffer' })
map('n', ']b', '<cmd>BufferLineCycleNext<cr>', { desc = 'Next Buffer' })
map('n', '[B', '<cmd>BufferLineMovePrev<cr>', { desc = 'Move buffer prev' })
map('n', ']B', '<cmd>BufferLineMoveNext<cr>', { desc = 'Move buffer next' })

-- ============================================================
-- Code / LSP
-- ============================================================
map('n', '<leader>cd', vim.diagnostic.open_float, { desc = 'Line Diagnostics' })

local function diag_jump(next, severity)
  return function()
    vim.diagnostic.jump {
      count = (next and 1 or -1) * vim.v.count1,
      severity = severity and vim.diagnostic.severity[severity] or nil,
      float = true,
    }
  end
end
map('n', ']d', diag_jump(true), { desc = 'Next Diagnostic' })
map('n', '[d', diag_jump(false), { desc = 'Prev Diagnostic' })
map('n', ']e', diag_jump(true, 'ERROR'), { desc = 'Next Error' })
map('n', '[e', diag_jump(false, 'ERROR'), { desc = 'Prev Error' })
map('n', ']w', diag_jump(true, 'WARN'), { desc = 'Next Warning' })
map('n', '[w', diag_jump(false, 'WARN'), { desc = 'Prev Warning' })

map({ 'n', 'x' }, '<leader>cf', function()
  require('conform').format { async = true }
end, { desc = 'Format' })

-- LazyVim's LSP buffer-local keys (kickstart's gr* keys keep working too).
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('custom-lazyvim-lsp-keys', { clear = true }),
  callback = function(event)
    local function lspmap(keys, func, desc, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
    end
    lspmap('gd', vim.lsp.buf.definition, 'Goto Definition')
    lspmap('gr', vim.lsp.buf.references, 'References')
    lspmap('gI', vim.lsp.buf.implementation, 'Goto Implementation')
    lspmap('gy', vim.lsp.buf.type_definition, 'Goto Type Definition')
    lspmap('gD', vim.lsp.buf.declaration, 'Goto Declaration')
    lspmap('<leader>ca', vim.lsp.buf.code_action, 'Code Action', { 'n', 'x' })
    lspmap('<leader>cr', vim.lsp.buf.rename, 'Rename')
  end,
})

-- ============================================================
-- Diagnostics / lists (Trouble, LazyVim keys)
-- ============================================================
map('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', { desc = 'Diagnostics (Trouble)' })
map('n', '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', { desc = 'Buffer Diagnostics (Trouble)' })
map('n', '<leader>cs', '<cmd>Trouble symbols toggle<cr>', { desc = 'Symbols (Trouble)' })
map('n', '<leader>cS', '<cmd>Trouble lsp toggle<cr>', { desc = 'LSP references/definitions/... (Trouble)' })
map('n', '<leader>xL', '<cmd>Trouble loclist toggle<cr>', { desc = 'Location List (Trouble)' })
map('n', '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', { desc = 'Quickfix List (Trouble)' })
map('n', '[q', function()
  if require('trouble').is_open() then
    require('trouble').prev { skip_groups = true, jump = true }
  else
    local ok, err = pcall(vim.cmd.cprev)
    if not ok then vim.notify(tostring(err), vim.log.levels.ERROR) end
  end
end, { desc = 'Previous Trouble/Quickfix Item' })
map('n', ']q', function()
  if require('trouble').is_open() then
    require('trouble').next { skip_groups = true, jump = true }
  else
    local ok, err = pcall(vim.cmd.cnext)
    if not ok then vim.notify(tostring(err), vim.log.levels.ERROR) end
  end
end, { desc = 'Next Trouble/Quickfix Item' })

-- ============================================================
-- Git (LazyVim keys)
-- ============================================================
map('n', '<leader>gg', '<cmd>LazyGit<cr>', { desc = 'Lazygit (Root Dir)' })
map('n', '<leader>gG', '<cmd>LazyGit<cr>', { desc = 'Lazygit (cwd)' })

map({ 'n', 'x' }, '<leader>ghs', ':Gitsigns stage_hunk<CR>', { desc = 'Stage Hunk' })
map({ 'n', 'x' }, '<leader>ghr', ':Gitsigns reset_hunk<CR>', { desc = 'Reset Hunk' })
map('n', '<leader>ghS', function() require('gitsigns').stage_buffer() end, { desc = 'Stage Buffer' })
map('n', '<leader>ghu', function() require('gitsigns').undo_stage_hunk() end, { desc = 'Undo Stage Hunk' })
map('n', '<leader>ghR', function() require('gitsigns').reset_buffer() end, { desc = 'Reset Buffer' })
map('n', '<leader>ghp', function() require('gitsigns').preview_hunk_inline() end, { desc = 'Preview Hunk Inline' })
map('n', '<leader>ghb', function() require('gitsigns').blame_line { full = true } end, { desc = 'Blame Line' })
map('n', '<leader>ghB', function() require('gitsigns').blame() end, { desc = 'Blame Buffer' })
map('n', '<leader>ghd', function() require('gitsigns').diffthis() end, { desc = 'Diff This' })
map('n', '<leader>ghD', function() require('gitsigns').diffthis '~' end, { desc = 'Diff This ~' })

map('n', '<leader>gc', function() telescope().git_commits() end, { desc = 'Commits' })
map('n', '<leader>gl', function() telescope().git_commits() end, { desc = 'Commits' })
map('n', '<leader>gs', function() telescope().git_status() end, { desc = 'Status' })
map('n', '<leader>gS', function() telescope().git_stash() end, { desc = 'Git Stash' })

-- ============================================================
-- Windows / general (LazyVim keys & behavior)
-- ============================================================
local terminal = require('custom.plugins.terminal')

local function toggle_terminal() terminal.toggle(vim.v.count) end

-- `<C-/>` is sent as `<C-_>` by many terminals, so map both spellings.
-- Also mapped in Insert mode so the editor's Insert mode can be preserved when
-- returning from the terminal.
map({ 'n', 'i', 't' }, '<C-/>', toggle_terminal, { desc = 'Toggle Terminal', silent = true })
map({ 'n', 'i', 't' }, '<C-_>', toggle_terminal, { desc = 'Toggle Terminal', silent = true })

-- Window navigation from Terminal mode as well, so Ctrl+hjkl works while the
-- terminal has focus (terminal input mode would otherwise send them to shell).
local function navigate_window(dir)
  return function() vim.cmd('wincmd ' .. dir) end
end

map('t', '<C-h>', navigate_window 'h', { desc = 'Move focus to the left window', silent = true })
map('t', '<C-j>', navigate_window 'j', { desc = 'Move focus to the lower window', silent = true })
map('t', '<C-k>', navigate_window 'k', { desc = 'Move focus to the upper window', silent = true })
map('t', '<C-l>', navigate_window 'l', { desc = 'Move focus to the right window', silent = true })

-- Resize the current window by 2 cells (or a count prefix, e.g. 5<C-Right>).
-- Also mapped in terminal mode so the terminal can be resized while focused.
local function resize_window(axis, delta)
  return function()
    local step = vim.v.count > 0 and vim.v.count or 2
    local sign = delta > 0 and '+' or '-'
    local cmd = axis == 'width' and ('vertical resize ' .. sign .. step) or ('resize ' .. sign .. step)
    vim.cmd(cmd)
  end
end

map({ 'n', 't' }, '<C-Left>', resize_window('width', -1), { desc = 'Decrease window width', silent = true })
map({ 'n', 't' }, '<C-Right>', resize_window('width', 1), { desc = 'Increase window width', silent = true })
map({ 'n', 't' }, '<C-Up>', resize_window('height', 1), { desc = 'Increase window height', silent = true })
map({ 'n', 't' }, '<C-Down>', resize_window('height', -1), { desc = 'Decrease window height', silent = true })

map('n', '<leader>-', '<C-W>s', { desc = 'Split Window Below', remap = true })
map('n', '<leader>|', '<C-W>v', { desc = 'Split Window Right', remap = true })
map('n', '<leader>wd', '<C-W>c', { desc = 'Delete Window', remap = true })
map('n', '<leader>qq', '<cmd>qa<cr>', { desc = 'Quit All' })
map('n', '<leader>fn', '<cmd>enew<cr>', { desc = 'New File' })
map('n', '<leader>ui', vim.show_pos, { desc = 'Inspect Pos' })
map('n', '<leader>ur', '<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>', { desc = 'Redraw / Clear hlsearch / Diff Update' })

-- Better j/k on wrapped lines
map({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { desc = 'Down', expr = true, silent = true })
map({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { desc = 'Up', expr = true, silent = true })

-- Move lines with Alt+j / Alt+k
map('n', '<A-j>', "<cmd>execute 'move .+' . v:count1<cr>==", { desc = 'Move Down' })
map('n', '<A-k>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = 'Move Up' })
map('i', '<A-j>', '<esc><cmd>m .+1<cr>==gi', { desc = 'Move Down' })
map('i', '<A-k>', '<esc><cmd>m .-2<cr>==gi', { desc = 'Move Up' })
map('v', '<A-j>', ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = 'Move Down' })
map('v', '<A-k>', ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = 'Move Up' })

-- Save with Ctrl+S, better visual indenting
map({ 'i', 'x', 'n', 's' }, '<C-s>', '<cmd>w<cr><esc>', { desc = 'Save File' })
map('x', '<', '<gv')
map('x', '>', '>gv')

-- ============================================================
-- which-key groups (LazyVim names)
-- ============================================================
local ok, wk = pcall(require, 'which-key')
if ok then
  wk.add {
    { '<leader>b', group = 'buffer' },
    { '<leader>c', group = 'code' },
    { '<leader>d', group = 'debug' },
    { '<leader>f', group = 'file/find' },
    { '<leader>g', group = 'git' },
    { '<leader>gh', group = 'hunks' },
    { '<leader>q', group = 'quit/session' },
    { '<leader>t', group = 'test/toggle' },
    { '<leader>u', group = 'ui' },
    { '<leader>x', group = 'diagnostics/quickfix' },
  }
end
