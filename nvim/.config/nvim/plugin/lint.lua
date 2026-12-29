vim.pack.add{
  'https://github.com/mfussenegger/nvim-lint',
}

local lint = require('lint')

lint.linters_by_ft = {
  sh = { 'shellcheck' },
  bash = { 'shellcheck' },
}

lint.linters.shellcheck.args = { '--enable=all', '--format=json1', '-' }

vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
    group = vim.api.nvim_create_augroup('nvim-lint', { clear = true }),
    callback = function()
        lint.try_lint()
    end,
})
