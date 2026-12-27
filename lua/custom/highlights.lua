-- Achroma-palette colorscheme layer.
--
-- Built on top of the achroma plugin (which supplies a complete base), but all
-- UI, syntax, diagnostic, git and plugin highlights are mapped onto this
-- custom teal / sage / off-white palette. Two strong accents are reserved for
-- specific jobs:
--   gold  -> active search / filters, warnings, TODOs, modified markers
--   rust  -> errors, deletions, substitute / error messages
--
-- Tweak the palette below to taste, then in Neovim run:
--   :lua require('custom.highlights').apply()
local palette = {
  -- Provided palette -----------------------------------------------------
  bg = '#121617', -- rgb(18, 22, 23)
  surface = '#343c3e', -- rgb(52, 60, 62)
  deep_teal = '#2d4b53', -- rgb(45, 75, 83)
  teal = '#4f8689', -- rgb(79, 134, 137)
  teal_light = '#63948e', -- rgb(99, 148, 142)
  sage = '#a7b6b3', -- rgb(167, 182, 179)
  offwhite = '#f7f9f8', -- rgb(247, 249, 248)
  gold = '#ddcc72', -- rgb(221, 204, 114)  (use sparingly)
  rust = '#773010', -- rgb(119, 48, 16)    (use sparingly)

  -- Derived tones (blends of the base palette above) ---------------------
  bg_soft = '#171c1d', -- bg + 15% surface (sidebars, inactive tabs)
  bg_float = '#181d1e', -- bg + 18% surface (floats, popups)
  bg_cursor = '#1a2021', -- bg + 25% surface (cursorline, hover)
  bg_ref = '#23292a', -- bg + 50% surface (LSP references)
  comment = '#778381', -- sage 68% over bg
  punct = '#6e7978', -- sage 62% over bg
  line_nr = '#6b7675', -- sage 60% over bg
  faint = '#5c6665', -- sage 50% over bg
  muted = '#828e8c', -- sage 75% over bg
  string = '#99afac', -- teal_light 20% into sage
  property = '#7fa0a0', -- teal 45% into sage
  rust_soft = '#b79484', -- rust 50% into offwhite (readable error text)
  diff_add_bg = '#222f2f', -- teal_light 20% into bg
  diff_change_bg = '#1e2e32', -- deep_teal 45% into bg
  diff_delete_bg = '#2b1c15', -- rust 25% into bg

  -- Syntax roles ---------------------------------------------------------
  text = '#a7b6b3', -- sage: normal text, variables, instances
  func = '#f7f9f8', -- offwhite: functions / methods (bold)
  keyword = '#63948e', -- teal light: keywords / statements (bold)
  type = '#a7b6b3', -- sage: types / classes (bold)
  constant = '#f7f9f8', -- offwhite: constants / numbers / booleans
  param = '#a7b6b3', -- sage: parameters (italic)
  namespace = '#63948e', -- teal light: namespaces / modules
  operator = '#7fa0a0', -- teal-sage: operators
  escape = '#ddcc72', -- gold: string escapes only (sparing syntax accent)
}

local M = { palette = palette }

local function hl(group, spec) vim.api.nvim_set_hl(0, group, spec) end

local function set(groups, spec)
  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, spec)
  end
end

local function link(groups, target)
  if type(groups) == 'string' then groups = { groups } end
  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, { link = target })
  end
end

function M.apply()
  local p = palette

  -- Editor UI ------------------------------------------------------------
  hl('Normal', { fg = p.text, bg = p.bg })
  hl('NormalNC', { fg = p.muted, bg = p.bg })
  hl('NormalFloat', { fg = p.text, bg = p.bg_float })
  hl('FloatBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('FloatTitle', { fg = p.teal_light, bg = p.bg_float, bold = true })
  hl('FloatFooter', { fg = p.comment, bg = p.bg_float })

  hl('Cursor', { fg = p.bg, bg = p.offwhite })
  hl('lCursor', { fg = p.bg, bg = p.offwhite })
  hl('CursorIM', { fg = p.bg, bg = p.offwhite })
  hl('TermCursor', { fg = p.bg, bg = p.teal_light })
  hl('CursorLine', { bg = p.bg_cursor })
  hl('CursorColumn', { bg = p.bg_cursor })
  hl('ColorColumn', { bg = p.bg_soft })
  hl('CursorLineNr', { fg = p.offwhite, bold = true })
  hl('LineNr', { fg = p.line_nr })
  hl('LineNrAbove', { fg = p.line_nr })
  hl('LineNrBelow', { fg = p.line_nr })
  hl('SignColumn', { bg = p.bg })
  hl('CursorLineSign', { bg = p.bg_cursor })
  hl('FoldColumn', { fg = p.faint, bg = p.bg })
  hl('CursorLineFold', { fg = p.comment, bg = p.bg_cursor })
  hl('Folded', { fg = p.muted, bg = p.bg_cursor })

  hl('EndOfBuffer', { fg = p.bg })
  hl('NonText', { fg = p.surface })
  hl('Whitespace', { fg = p.surface })
  hl('SpecialKey', { fg = p.surface })
  hl('Conceal', { fg = p.comment })
  hl('MatchParen', { fg = p.offwhite, bg = p.deep_teal, bold = true })

  -- Statusline / tabs / split chrome ------------------------------------
  hl('StatusLine', { fg = p.offwhite, bg = p.surface })
  hl('StatusLineNC', { fg = p.muted, bg = p.bg_soft })
  hl('WinBar', { fg = p.teal_light, bg = p.bg, bold = true })
  hl('WinBarNC', { fg = p.muted, bg = p.bg })
  hl('WinSeparator', { fg = p.deep_teal, bg = p.bg })
  hl('VertSplit', { fg = p.deep_teal, bg = p.bg })
  hl('TabLine', { fg = p.muted, bg = p.bg_soft })
  hl('TabLineSel', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('TabLineFill', { bg = p.bg })

  -- Messages -------------------------------------------------------------
  hl('ErrorMsg', { fg = p.offwhite, bg = p.rust, bold = true })
  hl('WarningMsg', { fg = p.gold, bold = true })
  hl('ModeMsg', { fg = p.offwhite, bold = true })
  hl('MoreMsg', { fg = p.teal_light, bold = true })
  hl('Question', { fg = p.teal_light })
  hl('MsgArea', { fg = p.text })
  hl('MsgSeparator', { fg = p.deep_teal, bg = p.bg_float })

  -- Selection / search ---------------------------------------------------
  hl('Visual', { fg = p.offwhite, bg = p.deep_teal })
  hl('VisualNOS', { bg = p.deep_teal })
  hl('Search', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('IncSearch', { fg = p.bg, bg = p.gold, bold = true })
  hl('CurSearch', { fg = p.bg, bg = p.gold, bold = true })
  hl('Substitute', { fg = p.offwhite, bg = p.rust, bold = true })
  hl('QuickFixLine', { fg = p.offwhite, bg = p.deep_teal })

  -- Popup menu -----------------------------------------------------------
  hl('Pmenu', { fg = p.text, bg = p.bg_float })
  hl('PmenuSel', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('PmenuSbar', { bg = p.bg_cursor })
  hl('PmenuThumb', { bg = p.surface })
  hl('PmenuKind', { fg = p.teal_light, bg = p.bg_float })
  hl('PmenuKindSel', { fg = p.offwhite, bg = p.deep_teal })
  hl('PmenuExtra', { fg = p.comment, bg = p.bg_float })
  hl('PmenuExtraSel', { fg = p.muted, bg = p.deep_teal })
  hl('WildMenu', { fg = p.offwhite, bg = p.deep_teal, bold = true })

  -- Diff / spell ---------------------------------------------------------
  hl('DiffAdd', { fg = p.sage, bg = p.diff_add_bg })
  hl('DiffChange', { fg = p.sage, bg = p.diff_change_bg })
  hl('DiffDelete', { fg = p.rust_soft, bg = p.diff_delete_bg })
  hl('DiffText', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('DiffTextAdd', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('Added', { fg = p.teal_light })
  hl('Changed', { fg = p.gold })
  hl('Removed', { fg = p.rust_soft })
  hl('diffAdded', { fg = p.teal_light })
  hl('diffChanged', { fg = p.gold })
  hl('diffRemoved', { fg = p.rust_soft })
  hl('diffFile', { fg = p.teal_light, bold = true })
  hl('diffNewFile', { fg = p.teal_light })
  hl('diffOldFile', { fg = p.comment })
  hl('diffIndexLine', { fg = p.comment })
  hl('diffLine', { fg = p.property })
  hl('diffSubname', { fg = p.comment, italic = true })
  hl('SpellBad', { undercurl = true, sp = p.rust_soft })
  hl('SpellCap', { undercurl = true, sp = p.gold })
  hl('SpellLocal', { undercurl = true, sp = p.teal_light })
  hl('SpellRare', { undercurl = true, sp = p.property })

  -- Classic Vim syntax groups -------------------------------------------
  hl('Comment', { fg = p.comment, italic = true })
  hl('SpecialComment', { fg = p.comment, italic = true })
  hl('Constant', { fg = p.constant })
  hl('String', { fg = p.string, italic = true })
  hl('Character', { fg = p.constant })
  hl('Number', { fg = p.constant })
  hl('Boolean', { fg = p.constant })
  hl('Float', { fg = p.constant })
  hl('Identifier', { fg = p.text })
  hl('Function', { fg = p.func, bold = true })
  hl('Statement', { fg = p.keyword, bold = true })
  hl('Conditional', { fg = p.keyword, bold = true })
  hl('Repeat', { fg = p.keyword, bold = true })
  hl('Label', { fg = p.keyword, bold = true })
  hl('Operator', { fg = p.operator })
  hl('Keyword', { fg = p.keyword, bold = true })
  hl('Include', { fg = p.keyword, bold = true })
  hl('Define', { fg = p.keyword, bold = true })
  hl('Macro', { fg = p.keyword, bold = true })
  hl('PreProc', { fg = p.keyword, bold = true })
  hl('PreCondit', { fg = p.keyword, bold = true })
  hl('StorageClass', { fg = p.keyword, bold = true })
  hl('Type', { fg = p.type, bold = true })
  hl('Structure', { fg = p.type, bold = true })
  hl('Typedef', { fg = p.type, bold = true })
  hl('Tag', { fg = p.keyword, bold = true })
  hl('Special', { fg = p.property })
  hl('SpecialChar', { fg = p.escape })
  hl('Delimiter', { fg = p.punct })
  hl('Debug', { fg = p.gold })
  hl('Error', { fg = p.rust_soft })
  hl('Exception', { fg = p.rust_soft })
  hl('Todo', { fg = p.gold, bold = true })
  hl('Title', { fg = p.offwhite, bold = true })
  hl('Directory', { fg = p.teal_light })
  hl('Underlined', { fg = p.teal_light, underline = true })
  hl('Ignore', { fg = p.faint })

  -- Tree-sitter syntax ---------------------------------------------------
  -- Functions / methods
  set({
    '@function',
    '@function.call',
    '@function.builtin',
    '@function.macro',
    '@function.method',
    '@function.method.call',
    '@method',
    '@method.call',
  }, { fg = p.func, bold = true })

  -- Types / classes / constructors
  set({
    '@type',
    '@type.builtin',
    '@type.definition',
    '@type.parameter',
    '@constructor',
    '@structure',
    '@enum',
  }, { fg = p.type, bold = true })

  -- Keywords / statements
  set({
    '@keyword',
    '@keyword.operator',
    '@keyword.function',
    '@keyword.return',
    '@keyword.conditional',
    '@keyword.conditional.ternary',
    '@keyword.repeat',
    '@keyword.import',
    '@keyword.exception',
    '@keyword.directive',
    '@keyword.directive.define',
    '@keyword.storage',
    '@keyword.modifier',
    '@keyword.type',
    '@keyword.coroutine',
    '@keyword.debug',
    '@keyword.export',
    '@type.qualifier',
    '@label',
    '@include',
  }, { fg = p.keyword, bold = true })

  -- Variables / parameters / properties
  set({ '@variable' }, { fg = p.text })
  set({ '@variable.builtin' }, { fg = p.keyword, italic = true })
  set({ '@parameter', '@variable.parameter', '@variable.parameter.builtin' }, { fg = p.param, italic = true })
  set({ '@property', '@field', '@variable.member' }, { fg = p.property })

  -- Constants / numbers / booleans
  set({
    '@constant',
    '@constant.builtin',
    '@constant.macro',
    '@number',
    '@number.float',
    '@boolean',
    '@float',
    '@character',
    '@symbol',
  }, { fg = p.constant })
  hl('@character.special', { fg = p.escape })

  -- Strings / escapes
  set({
    '@string',
    '@string.regex',
    '@string.regexp',
    '@string.special',
    '@string.special.symbol',
    '@string.special.path',
    '@string.special.url',
  }, { fg = p.string, italic = true })
  set({ '@string.escape', '@string.special.escape' }, { fg = p.escape })

  -- Operators / punctuation / comments
  set({ '@operator' }, { fg = p.operator })
  set({ '@punctuation.bracket', '@punctuation.delimiter' }, { fg = p.punct })
  set({ '@punctuation.special' }, { fg = p.property })
  set({ '@comment', '@comment.documentation' }, { fg = p.comment, italic = true })

  -- Namespaces / attributes / tags / errors
  set({ '@namespace', '@module', '@module.builtin' }, { fg = p.namespace })
  set({ '@attribute', '@attribute.builtin', '@attribute.macro' }, { fg = p.keyword, italic = true })
  set({ '@tag', '@tag.builtin' }, { fg = p.keyword, bold = true })
  hl('@tag.attribute', { fg = p.property })
  hl('@tag.delimiter', { fg = p.punct })
  hl('@error', { fg = p.rust_soft })
  hl('@exception', { fg = p.rust_soft })
  hl('@diff.plus', { fg = p.teal_light })
  hl('@diff.minus', { fg = p.rust_soft })
  hl('@diff.delta', { fg = p.gold })

  -- Text / markup (markdown, doc comments, help files)
  hl('@text', { fg = p.text })
  hl('@text.title', { fg = p.offwhite, bold = true })
  hl('@text.literal', { fg = p.string })
  hl('@text.uri', { fg = p.teal_light, underline = true })
  hl('@text.reference', { fg = p.namespace })
  hl('@markup', { fg = p.text })
  hl('@markup.heading', { fg = p.offwhite, bold = true })
  hl('@markup.strong', { fg = p.offwhite, bold = true })
  hl('@markup.italic', { fg = p.text, italic = true })
  hl('@markup.strikethrough', { fg = p.comment, strikethrough = true })
  hl('@markup.underline', { underline = true })
  hl('@markup.link', { fg = p.teal_light, underline = true })
  hl('@markup.link.label', { fg = p.teal_light })
  hl('@markup.link.url', { fg = p.string, underline = true })
  hl('@markup.raw', { fg = p.string })

  -- LSP semantic tokens: keep semantic highlighting in the same hierarchy.
  local lsp_links = {
    ['@lsp.type.class'] = '@type',
    ['@lsp.type.enum'] = '@type',
    ['@lsp.type.enumMember'] = '@constant',
    ['@lsp.type.event'] = '@function',
    ['@lsp.type.interface'] = '@type',
    ['@lsp.type.struct'] = '@type',
    ['@lsp.type.type'] = '@type',
    ['@lsp.type.typeParameter'] = '@type',
    ['@lsp.type.function'] = '@function',
    ['@lsp.type.method'] = '@function',
    ['@lsp.type.macro'] = '@function',
    ['@lsp.type.variable'] = '@variable',
    ['@lsp.type.parameter'] = '@parameter',
    ['@lsp.type.property'] = '@property',
    ['@lsp.type.keyword'] = '@keyword',
    ['@lsp.type.modifier'] = '@keyword',
    ['@lsp.type.namespace'] = '@namespace',
    ['@lsp.type.decorator'] = '@attribute',
    ['@lsp.type.operator'] = '@operator',
    ['@lsp.type.number'] = '@number',
    ['@lsp.type.string'] = '@string',
    ['@lsp.type.regexp'] = '@string',
    ['@lsp.type.comment'] = '@comment',
  }
  for from, to in pairs(lsp_links) do
    link(from, to)
  end

  -- Diagnostics ----------------------------------------------------------
  local diagnostic = {
    Error = { fg = p.rust_soft },
    Warn = { fg = p.gold },
    Info = { fg = p.teal_light },
    Hint = { fg = p.property },
    Ok = { fg = p.sage },
  }
  for level, spec in pairs(diagnostic) do
    hl('Diagnostic' .. level, spec)
    hl('DiagnosticSign' .. level, spec)
    hl('DiagnosticFloating' .. level, spec)
    hl('DiagnosticVirtualText' .. level, spec)
    hl('DiagnosticVirtualLines' .. level, spec)
    hl('Diagnostic' .. level .. 'Title', vim.tbl_extend('force', spec, { bold = true }))
    local underline = { sp = spec.fg }
    if level == 'Ok' then
      underline.underline = true
    else
      underline.undercurl = true
    end
    hl('DiagnosticUnderline' .. level, underline)
  end
  hl('DiagnosticNormal', { fg = p.text, bg = p.bg_float })
  hl('DiagnosticBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('DiagnosticSource', { fg = p.comment })
  hl('DiagnosticPos', { fg = p.comment })
  hl('DiagnosticCode', { fg = p.teal_light })
  hl('DiagnosticDeprecated', { sp = p.rust_soft, strikethrough = true })
  hl('DiagnosticUnnecessary', { fg = p.comment, italic = true })

  -- LSP references / inlay hints / lenses / snippets --------------------
  set({ 'LspReferenceText', 'LspReferenceRead', 'LspReferenceWrite', 'LspReferenceTarget' }, { bg = p.bg_ref })
  hl('LspInlayHint', { fg = p.comment, italic = true })
  hl('LspCodeLens', { fg = p.comment, italic = true })
  hl('LspCodeLensSeparator', { fg = p.faint })
  hl('LspSignatureActiveParameter', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('LspFloatWinNormal', { fg = p.text, bg = p.bg_float })
  hl('LspFloatWinBorder', { fg = p.deep_teal, bg = p.bg_float })
  set({ 'IlluminatedWordText', 'IlluminatedWordRead', 'IlluminatedWordWrite' }, { bg = p.bg_ref })
  hl('SnippetTabstop', { bg = p.surface })
  hl('SnippetTabstopActive', { fg = p.offwhite, bg = p.deep_teal, bold = true })

  -- Git signs ------------------------------------------------------------
  set({ 'GitSignsAdd', 'GitSignsAddNr', 'GitSignsAddCul' }, { fg = p.teal_light })
  set({ 'GitSignsChange', 'GitSignsChangeNr', 'GitSignsChangeCul' }, { fg = p.gold })
  set({
    'GitSignsDelete',
    'GitSignsDeleteNr',
    'GitSignsDeleteCul',
    'GitSignsTopdelete',
    'GitSignsTopdeleteNr',
    'GitSignsTopdeleteCul',
    'GitSignsChangedelete',
    'GitSignsChangedeleteNr',
    'GitSignsChangedeleteCul',
  }, { fg = p.rust_soft })
  set({ 'GitSignsUntracked', 'GitSignsUntrackedNr', 'GitSignsUntrackedCul' }, { fg = p.property })
  hl('GitSignsCurrentLineBlame', { fg = p.comment, italic = true })
  hl('GitSignsAddInline', { fg = p.bg, bg = p.teal_light })
  hl('GitSignsChangeInline', { fg = p.bg, bg = p.gold })
  hl('GitSignsDeleteInline', { fg = p.bg, bg = p.rust_soft })
  hl('GitSignsDeleteVirtLn', { fg = p.rust_soft, bg = p.diff_delete_bg })
  hl('GitSignsDeleteVirtLnInLine', { fg = p.bg, bg = p.rust_soft })
  hl('GitSignsVirtLnum', { fg = p.rust_soft, bg = p.diff_delete_bg })

  -- todo-comments: strong accents live only on the keyword itself --------
  local todo = {
    TODO = { fg = p.gold, bg = p.gold, bg_fg = p.bg },
    WARN = { fg = p.gold, bg = p.gold, bg_fg = p.bg },
    ERROR = { fg = p.rust_soft, bg = p.rust, bg_fg = p.offwhite },
    FIX = { fg = p.rust_soft, bg = p.rust, bg_fg = p.offwhite },
    NOTE = { fg = p.teal_light, bg = p.teal_light, bg_fg = p.bg },
    PERF = { fg = p.sage, bg = p.sage, bg_fg = p.bg },
    HACK = { fg = p.property, bg = p.property, bg_fg = p.bg },
  }
  for name, c in pairs(todo) do
    hl('TodoFg' .. name, { fg = c.fg })
    hl('TodoSign' .. name, { fg = c.fg })
    hl('TodoBg' .. name, { fg = c.bg_fg, bg = c.bg, bold = true })
  end
  link('@comment.todo', 'TodoSignTODO')
  link('@comment.note', 'TodoSignNOTE')
  link('@comment.warning', 'TodoSignWARN')
  link('@comment.error', 'TodoSignERROR')

  -- which-key ------------------------------------------------------------
  hl('WhichKey', { fg = p.offwhite, bold = true })
  hl('WhichKeyGroup', { fg = p.keyword, bold = true })
  hl('WhichKeyDesc', { fg = p.text })
  hl('WhichKeyFloat', { bg = p.bg_float })
  hl('WhichKeyBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('WhichKeyTitle', { fg = p.teal_light, bg = p.bg_float, bold = true })
  hl('WhichKeySeparator', { fg = p.faint })
  hl('WhichKeyValue', { fg = p.property })

  -- mini.statusline ------------------------------------------------------
  hl('MiniStatuslineModeNormal', { fg = p.bg, bg = p.teal_light, bold = true })
  hl('MiniStatuslineModeInsert', { fg = p.bg, bg = p.sage, bold = true })
  hl('MiniStatuslineModeVisual', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('MiniStatuslineModeReplace', { fg = p.offwhite, bg = p.rust, bold = true })
  hl('MiniStatuslineModeCommand', { fg = p.bg, bg = p.gold, bold = true })
  hl('MiniStatuslineModeOther', { fg = p.bg, bg = p.teal, bold = true })
  hl('MiniStatuslineFilename', { fg = p.sage, bg = p.surface })
  hl('MiniStatuslineFileinfo', { fg = p.offwhite, bg = p.surface })
  hl('MiniStatuslineDevinfo', { fg = p.teal_light, bg = p.surface })
  hl('MiniStatuslineInactive', { fg = p.muted, bg = p.bg_soft })

  -- mini.nvim extras -----------------------------------------------------
  hl('MiniCursorword', { bg = p.bg_ref })
  hl('MiniCursorwordCurrent', { bg = p.bg_ref })
  hl('MiniIndentscopeSymbol', { fg = p.surface })
  hl('MiniIndentscopePrefix', { nocombine = true })
  hl('MiniJump', { fg = p.bg, bg = p.gold, bold = true })
  hl('MiniJump2dSpot', { fg = p.gold, bold = true })
  hl('MiniSurround', { fg = p.bg, bg = p.gold })
  hl('MiniCompletionActiveParameter', { underline = true, sp = p.gold })
  hl('MiniTrailspace', { bg = p.diff_delete_bg })

  -- Telescope ------------------------------------------------------------
  hl('TelescopeNormal', { fg = p.text, bg = p.bg_float })
  hl('TelescopeBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('TelescopeTitle', { fg = p.teal_light, bg = p.bg_float, bold = true })
  hl('TelescopePromptNormal', { fg = p.offwhite, bg = p.bg_float })
  hl('TelescopePromptBorder', { fg = p.teal_light, bg = p.bg_float })
  hl('TelescopePromptTitle', { fg = p.teal_light, bg = p.bg_float, bold = true })
  hl('TelescopePromptPrefix', { fg = p.teal_light })
  hl('TelescopePromptCounter', { fg = p.comment })
  hl('TelescopeResultsNormal', { fg = p.text, bg = p.bg_float })
  hl('TelescopeResultsBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('TelescopeResultsTitle', { fg = p.teal_light, bg = p.bg_float, bold = true })
  hl('TelescopePreviewNormal', { fg = p.text, bg = p.bg_float })
  hl('TelescopePreviewBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('TelescopePreviewTitle', { fg = p.teal_light, bg = p.bg_float, bold = true })
  hl('TelescopeSelection', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('TelescopeSelectionCaret', { fg = p.gold, bg = p.deep_teal })
  hl('TelescopeMultiSelection', { fg = p.teal_light })
  hl('TelescopeMultiIcon', { fg = p.gold })
  hl('TelescopeMatching', { fg = p.gold, bold = true })

  link('TelescopeResultsClass', '@type')
  link('TelescopeResultsStruct', '@type')
  link('TelescopeResultsField', '@field')
  link('TelescopeResultsIdentifier', '@variable')
  link('TelescopeResultsVariable', '@variable')
  link('TelescopeResultsFunction', '@function')
  link('TelescopeResultsMethod', '@function')
  link('TelescopeResultsConstant', '@constant')
  link('TelescopeResultsNumber', '@constant')
  link('TelescopeResultsComment', '@comment')
  link('TelescopeResultsSpecialComment', '@comment')
  link('TelescopeResultsOperator', '@operator')
  link('TelescopeResultsLineNr', 'LineNr')

  -- neo-tree -------------------------------------------------------------
  hl('NeoTreeNormal', { fg = p.text, bg = p.bg_soft })
  hl('NeoTreeNormalNC', { fg = p.text, bg = p.bg_soft })
  hl('NeoTreeCursorLine', { bg = p.bg_cursor })
  hl('NeoTreeSignColumn', { bg = p.bg_soft })
  hl('NeoTreeStatusLine', { fg = p.offwhite, bg = p.bg_soft })
  hl('NeoTreeStatusLineNC', { fg = p.muted, bg = p.bg_soft })
  hl('NeoTreeVertSplit', { fg = p.deep_teal, bg = p.bg_soft })
  hl('NeoTreeWinSeparator', { fg = p.deep_teal, bg = p.bg_soft })
  hl('NeoTreeEndOfBuffer', { fg = p.bg_soft })
  hl('NeoTreeFloatBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('NeoTreeFloatNormal', { fg = p.text, bg = p.bg_float })
  hl('NeoTreeFloatTitle', { fg = p.teal_light, bg = p.bg_float, bold = true })
  hl('NeoTreeTitleBar', { fg = p.bg, bg = p.teal_light, bold = true })
  hl('NeoTreeRootName', { fg = p.offwhite, bold = true })
  hl('NeoTreeDirectoryName', { fg = p.teal_light, bold = true })
  hl('NeoTreeDirectoryIcon', { fg = p.teal_light })
  hl('NeoTreeFileIcon', { fg = p.property })
  hl('NeoTreeFileName', { fg = p.text })
  hl('NeoTreeFileNameOpened', { fg = p.offwhite, bold = true })
  hl('NeoTreeSymbolicLinkTarget', { fg = p.comment })
  hl('NeoTreeExpander', { fg = p.faint })
  hl('NeoTreeIndentMarker', { fg = p.surface })
  hl('NeoTreeModified', { fg = p.gold })
  hl('NeoTreeGitAdded', { fg = p.teal_light })
  hl('NeoTreeGitModified', { fg = p.gold })
  hl('NeoTreeGitDeleted', { fg = p.rust_soft })
  hl('NeoTreeGitRenamed', { fg = p.gold })
  hl('NeoTreeGitStaged', { fg = p.teal_light })
  hl('NeoTreeGitUnstaged', { fg = p.gold })
  hl('NeoTreeGitUntracked', { fg = p.property, italic = true })
  hl('NeoTreeGitConflict', { fg = p.rust_soft, bold = true, italic = true })
  hl('NeoTreeGitIgnored', { fg = p.faint })
  hl('NeoTreeIgnored', { fg = p.faint })
  hl('NeoTreeDotfile', { fg = p.comment })
  hl('NeoTreeHiddenByName', { fg = p.faint })
  hl('NeoTreeWindowsHidden', { fg = p.faint })
  hl('NeoTreeDimText', { fg = p.comment })
  hl('NeoTreeFadeText1', { fg = p.comment })
  hl('NeoTreeFadeText2', { fg = p.faint })
  hl('NeoTreeMessage', { fg = p.comment, italic = true })
  hl('NeoTreeFilterTerm', { fg = p.gold, bold = true })
  hl('NeoTreeBufferNumber', { fg = p.line_nr })
  hl('NeoTreeFileStats', { fg = p.faint })
  hl('NeoTreeFileStatsHeader', { fg = p.comment, bold = true })
  hl('NeoTreeTabActive', { fg = p.offwhite, bg = p.bg_soft, bold = true })
  hl('NeoTreeTabInactive', { fg = p.comment, bg = p.bg_soft })
  hl('NeoTreeTabSeparatorActive', { fg = p.teal_light, bg = p.bg_soft })
  hl('NeoTreeTabSeparatorInactive', { fg = p.surface, bg = p.bg_soft })
  hl('NeoTreePreview', { fg = p.offwhite, bg = p.deep_teal })
  hl('NeoTreeSelected', { fg = p.offwhite, bold = true })

  -- Trouble --------------------------------------------------------------
  hl('TroubleNormal', { fg = p.text, bg = p.bg_soft })
  hl('TroubleNormalNC', { fg = p.text, bg = p.bg_soft })
  hl('TroubleText', { fg = p.text })
  hl('TroubleCount', { fg = p.offwhite, bg = p.surface, bold = true })
  hl('TroubleFilename', { fg = p.offwhite })
  hl('TroubleDirectory', { fg = p.comment })
  hl('TroublePos', { fg = p.comment })
  hl('TroubleSource', { fg = p.comment, italic = true })
  hl('TroubleCode', { fg = p.teal_light })
  hl('TroublePreview', { fg = p.offwhite, bg = p.deep_teal })
  hl('TroubleIndent', { fg = p.surface })
  hl('TroubleIndentFoldClosed', { fg = p.teal_light })
  hl('TroubleIndentFoldOpen', { fg = p.comment })
  hl('TroubleStatusline', { fg = p.offwhite, bg = p.bg_soft })

  -- Bufferline -----------------------------------------------------------
  hl('BufferLineFill', { bg = p.bg })
  hl('BufferLineBackground', { fg = p.muted, bg = p.bg_soft })
  hl('BufferLineBuffer', { fg = p.muted, bg = p.bg_soft })
  hl('BufferLineBufferVisible', { fg = p.sage, bg = p.bg_cursor })
  hl('BufferLineBufferSelected', { fg = p.offwhite, bg = p.surface, bold = true })
  hl('BufferLineIndicatorSelected', { fg = p.teal_light, bg = p.surface })
  hl('BufferLineIndicatorVisible', { fg = p.deep_teal, bg = p.bg_cursor })
  hl('BufferLineSeparator', { fg = p.deep_teal, bg = p.bg_soft })
  hl('BufferLineSeparatorSelected', { fg = p.deep_teal, bg = p.surface })
  hl('BufferLineSeparatorVisible', { fg = p.deep_teal, bg = p.bg_cursor })
  hl('BufferLineCloseButton', { fg = p.comment, bg = p.bg_soft })
  hl('BufferLineCloseButtonSelected', { fg = p.teal_light, bg = p.surface })
  hl('BufferLineCloseButtonVisible', { fg = p.comment, bg = p.bg_cursor })
  hl('BufferLineModified', { fg = p.gold, bg = p.bg_soft })
  hl('BufferLineModifiedSelected', { fg = p.gold, bg = p.surface })
  hl('BufferLineModifiedVisible', { fg = p.gold, bg = p.bg_cursor })
  hl('BufferLineNumbers', { fg = p.line_nr, bg = p.bg_soft })
  hl('BufferLineNumbersSelected', { fg = p.offwhite, bg = p.surface, bold = true })
  hl('BufferLineNumbersVisible', { fg = p.comment, bg = p.bg_cursor })
  hl('BufferLineDiagnostic', { fg = p.comment, bg = p.bg_soft })
  hl('BufferLineDiagnosticSelected', { fg = p.offwhite, bg = p.surface, bold = true })
  hl('BufferLineDiagnosticVisible', { fg = p.comment, bg = p.bg_cursor })
  hl('BufferLineDuplicate', { fg = p.comment, bg = p.bg_soft, italic = true })
  hl('BufferLineDuplicateSelected', { fg = p.comment, bg = p.surface, italic = true })
  hl('BufferLineDuplicateVisible', { fg = p.comment, bg = p.bg_cursor, italic = true })
  hl('BufferLinePick', { fg = p.bg, bg = p.gold, bold = true })
  hl('BufferLinePickSelected', { fg = p.bg, bg = p.gold, bold = true })
  hl('BufferLinePickVisible', { fg = p.bg, bg = p.gold, bold = true })
  hl('BufferLineOffsetSeparator', { fg = p.deep_teal, bg = p.bg })
  hl('BufferLineGroupLabel', { fg = p.bg, bg = p.teal_light, bold = true })
  hl('BufferLineGroupSeparator', { fg = p.teal_light, bg = p.bg_soft })
  hl('BufferLineTab', { fg = p.muted, bg = p.bg_soft })
  hl('BufferLineTabClose', { fg = p.comment, bg = p.bg_soft })
  hl('BufferLineTabSelected', { fg = p.offwhite, bg = p.surface, bold = true })
  hl('BufferLineTabSeparator', { fg = p.deep_teal, bg = p.bg_soft })
  hl('BufferLineTabSeparatorSelected', { fg = p.deep_teal, bg = p.surface })
  hl('BufferLineTruncMarker', { fg = p.comment, bg = p.bg_soft })

  local bufferline_diag = {
    Error = p.rust_soft,
    Warning = p.gold,
    Info = p.teal_light,
    Hint = p.property,
  }
  for name, fg in pairs(bufferline_diag) do
    local prefix = 'BufferLine' .. name
    hl(prefix, { fg = fg, bg = p.bg_soft })
    hl(prefix .. 'Selected', { fg = fg, bg = p.surface, bold = true })
    hl(prefix .. 'Visible', { fg = fg, bg = p.bg_cursor })
    hl(prefix .. 'Diagnostic', { fg = fg, bg = p.bg_soft, sp = fg })
    hl(prefix .. 'DiagnosticSelected', { fg = fg, bg = p.surface, sp = fg, bold = true })
    hl(prefix .. 'DiagnosticVisible', { fg = fg, bg = p.bg_cursor, sp = fg })
  end

  -- blink.cmp ------------------------------------------------------------
  hl('BlinkCmpMenu', { fg = p.text, bg = p.bg_float })
  hl('BlinkCmpMenuBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('BlinkCmpMenuSelection', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('BlinkCmpLabel', { fg = p.text })
  hl('BlinkCmpLabelDeprecated', { fg = p.comment, strikethrough = true })
  hl('BlinkCmpLabelMatch', { fg = p.gold, bold = true })
  hl('BlinkCmpLabelDetail', { fg = p.comment })
  hl('BlinkCmpLabelDescription', { fg = p.property })
  hl('BlinkCmpSource', { fg = p.comment, italic = true })
  hl('BlinkCmpGhostText', { fg = p.faint, italic = true })
  hl('BlinkCmpDoc', { fg = p.text, bg = p.bg_float })
  hl('BlinkCmpDocBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('BlinkCmpDocCursorLine', { bg = p.bg_cursor })
  hl('BlinkCmpSignatureHelp', { fg = p.text, bg = p.bg_float })
  hl('BlinkCmpSignatureHelpBorder', { fg = p.deep_teal, bg = p.bg_float })
  hl('BlinkCmpSignatureHelpActiveParameter', { fg = p.offwhite, bg = p.deep_teal, bold = true })
  hl('BlinkCmpKind', { fg = p.type })
  link('BlinkCmpScrollBarThumb', 'PmenuThumb')
  link('BlinkCmpScrollBarGutter', 'PmenuSbar')

  local blink_kinds = {
    Text = '@variable',
    Variable = '@variable',
    File = '@variable',
    Constant = '@constant',
    Value = '@constant',
    Color = '@constant',
    Unit = '@constant',
    Enum = '@constant',
    EnumMember = '@constant',
    Function = '@function',
    Method = '@function',
    Event = '@function',
    Constructor = '@constructor',
    Class = '@type',
    Interface = '@type',
    Struct = '@type',
    TypeParameter = '@type',
    Module = '@namespace',
    Folder = '@namespace',
    Field = '@field',
    Property = '@property',
    Reference = '@property',
    Keyword = '@keyword',
    Snippet = '@keyword',
    Operator = '@operator',
  }
  for kind, target in pairs(blink_kinds) do
    link('BlinkCmpKind' .. kind, target)
  end

  -- Legacy nvim-cmp fallback links (harmless with blink.cmp) -------------
  link('CmpItemAbbr', 'BlinkCmpLabel')
  link('CmpItemAbbrDeprecated', 'BlinkCmpLabelDeprecated')
  link('CmpItemAbbrMatch', 'BlinkCmpLabelMatch')
  link('CmpItemAbbrMatchFuzzy', 'BlinkCmpLabelMatch')
  link('CmpItemMenu', 'BlinkCmpLabelDetail')
  for kind in pairs(blink_kinds) do
    link('CmpItemKind' .. kind, 'BlinkCmpKind' .. kind)
  end

  -- LSP / terminal / Mason / fidget bits ---------------------------------
  hl('FidgetTitle', { fg = p.teal_light, bold = true })
  hl('FidgetTask', { fg = p.comment })
  hl('MasonNormal', { fg = p.text, bg = p.bg_float })
  hl('MasonHeader', { fg = p.bg, bg = p.teal_light, bold = true })
  hl('MasonHeaderSecondary', { fg = p.bg, bg = p.sage, bold = true })
  hl('MasonHighlight', { fg = p.teal_light })
  hl('MasonHighlightBlock', { fg = p.bg, bg = p.teal_light })
  hl('MasonHighlightBlockBold', { fg = p.bg, bg = p.teal_light, bold = true })
  hl('MasonHighlightSecondary', { fg = p.gold })
  hl('MasonHighlightBlockSecondary', { fg = p.bg, bg = p.gold })
  hl('MasonHighlightBlockBoldSecondary', { fg = p.bg, bg = p.gold, bold = true })
  hl('MasonMuted', { fg = p.comment })
  hl('MasonMutedBlock', { fg = p.comment, bg = p.bg_cursor })
  hl('MasonMutedBlockBold', { fg = p.comment, bg = p.bg_cursor, bold = true })
  hl('MasonError', { fg = p.rust_soft })
  hl('MasonWarning', { fg = p.gold })
  hl('MasonHeading', { fg = p.offwhite, bold = true })
  hl('MasonLink', { fg = p.teal_light, underline = true })
  hl('LazyNormal', { fg = p.text, bg = p.bg_float })

  -- Terminal ANSI palette (for :terminal inside Neovim) ------------------
  vim.g.terminal_color_0 = p.bg
  vim.g.terminal_color_8 = p.comment
  vim.g.terminal_color_1 = p.rust_soft
  vim.g.terminal_color_9 = '#c4a99b'
  vim.g.terminal_color_2 = p.teal_light
  vim.g.terminal_color_10 = p.string
  vim.g.terminal_color_3 = p.gold
  vim.g.terminal_color_11 = '#e5da91'
  vim.g.terminal_color_4 = p.teal
  vim.g.terminal_color_12 = p.property
  vim.g.terminal_color_5 = p.property
  vim.g.terminal_color_13 = p.sage
  vim.g.terminal_color_6 = p.string
  vim.g.terminal_color_14 = p.string
  vim.g.terminal_color_7 = p.sage
  vim.g.terminal_color_15 = p.offwhite
end

-- Re-apply if achroma is reloaded later (e.g. :colorscheme achroma).
vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('custom-achroma-palette', { clear = true }),
  pattern = 'achroma',
  callback = function() M.apply() end,
})

return M
