-- Monochrome semantic highlights layered on top of achroma.
--
-- Achroma only has three syntax shades (syntax1/2/3), so functions, types and
-- variables end up looking almost the same. This module maps each code role to
-- its own pure-gray shade (R = G = B) plus bold/italic where useful.
--
-- Tweak the palette below to taste. Brighter numbers = more eye-catching.
local palette = {
  white = '#ffffff', -- functions / escape sequences
  bright = '#f2f2f2', -- constants, numbers, booleans
  light = '#e2e2e2', -- instances, variables, normal text
  keyword = '#d6d6d6', -- keywords, statements, operators like return/if/and
  type = '#b8b8b8', -- class names, types, constructors
  namespace = '#bdbdbd', -- modules, namespaces
  string = '#c8c8c8', -- strings
  parameter = '#b0b0b0', -- parameters, self/this, decorators
  property = '#a2a2a2', -- fields, properties, table keys (obj.field)
  operator = '#9e9e9e', -- operators
  punctuation = '#8f8f8f', -- brackets, commas, delimiters
  comment = '#858585', -- comments
}

local M = { palette = palette }

---@param groups string[]
---@param color string
---@param attrs? table
local function set(groups, color, attrs)
  local spec = vim.tbl_extend('force', { fg = color }, attrs or {})
  for _, name in ipairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

function M.apply()
  -- Base text: keep the background from the active achroma variant.
  local normal = vim.api.nvim_get_hl(0, { name = 'Normal', link = false })
  vim.api.nvim_set_hl(0, 'Normal', { fg = palette.light, bg = normal.bg })

  -- Functions and methods (definitions and calls).
  set({
    'Function',
    '@function',
    '@function.call',
    '@function.builtin',
    '@function.macro',
    '@function.method',
    '@function.method.call',
    '@method',
    '@method.call',
  }, palette.white, { bold = true })

  -- Class names, types, constructors.
  set({
    'Type',
    'Structure',
    'Typedef',
    '@type',
    '@type.builtin',
    '@type.definition',
    '@type.parameter',
    '@constructor',
    '@structure',
    '@enum',
  }, palette.type, { bold = true })

  -- Keywords and statements.
  set({
    'Keyword',
    'Statement',
    'Conditional',
    'Repeat',
    'Label',
    'Include',
    'PreProc',
    'PreCondit',
    'Define',
    'StorageClass',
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
    '@keyword.storage',
    '@keyword.modifier',
    '@keyword.type',
    '@keyword.coroutine',
    '@keyword.debug',
    '@keyword.export',
    '@label',
    '@type.qualifier',
  }, palette.keyword, { bold = true })

  -- Instances, local variables.
  set({ 'Identifier', '@variable' }, palette.light)

  -- Builtin variables (self, this, super) and parameters.
  set({ '@variable.builtin' }, palette.parameter, { italic = true })
  set({ '@parameter', '@variable.parameter' }, palette.parameter, { italic = true })

  -- Fields, properties, member access (obj.field, self.name).
  set({ '@property', '@field', '@variable.member' }, palette.property)

  -- Constants, numbers, booleans.
  set({
    'Constant',
    'Number',
    'Boolean',
    'Character',
    'Float',
    '@constant',
    '@constant.builtin',
    '@constant.macro',
    '@number',
    '@number.float',
    '@boolean',
    '@float',
    '@character',
  }, palette.bright)

  -- Strings (including regex/escapes). Escapes are bright and not italic.
  set({
    'String',
    '@string',
    '@string.regexp',
    '@string.regex',
    '@string.special',
    '@string.special.symbol',
    '@string.special.path',
    '@string.special.url',
  }, palette.string, { italic = true })
  set({ 'Special', 'SpecialChar', '@string.escape', '@string.special.escape' }, palette.bright)

  -- Operators and punctuation.
  set({ 'Operator', '@operator' }, palette.operator)
  set({
    'Delimiter',
    '@punctuation.bracket',
    '@punctuation.delimiter',
    '@punctuation.special',
  }, palette.punctuation)

  -- Comments.
  set({ 'Comment', 'SpecialComment', '@comment', '@comment.documentation' }, palette.comment, { italic = true })

  -- Namespaces, modules, decorators/attributes.
  set({ '@namespace', '@module' }, palette.namespace)
  set({ '@attribute', '@attribute.builtin', '@attribute.macro' }, palette.parameter, { italic = true })

  -- HTML/XML tags.
  set({ 'Tag', '@tag', '@tag.builtin' }, palette.type, { bold = true })
  set({ '@tag.attribute' }, palette.property)
  set({ '@tag.delimiter' }, palette.punctuation)

  -- LSP semantic tokens: align them with the Tree-sitter groups above.
  local lsp_links = {
    ['@lsp.type.class'] = '@type',
    ['@lsp.type.enum'] = '@type',
    ['@lsp.type.enumMember'] = '@constant',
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
    vim.api.nvim_set_hl(0, from, { link = to })
  end
end

-- Re-apply if the colorscheme is re-loaded later (e.g. :colorscheme achroma).
vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('custom-monochrome-highlights', { clear = true }),
  pattern = 'achroma',
  callback = function() M.apply() end,
})

return M
