-- Linting: run configured standalone linters and report via diagnostics.
vim.pack.add { 'https://github.com/mfussenegger/nvim-lint' }

local lint = require 'lint'

lint.linters_by_ft = {
  bash = { 'shellcheck' },
  sh = { 'shellcheck' },
  zsh = { 'shellcheck' },
  dockerfile = { 'hadolint' },
  markdown = { 'markdownlint-cli2' },
  python = { 'ruff' },
  yaml = { 'yamllint' },
}

vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
  group = vim.api.nvim_create_augroup('custom-lint', { clear = true }),
  callback = function()
    if vim.bo.buftype == '' and vim.bo.modifiable then lint.try_lint() end
  end,
})
