-- yank current buffer name to clipboard
vim.keymap.set('n', 'yb', function() vim.fn.setreg("+", vim.fn.expand '%:t') end, {})
