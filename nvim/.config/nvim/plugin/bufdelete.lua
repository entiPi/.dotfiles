vim.pack.add{
    'https://github.com/famiu/bufdelete.nvim',
}

-- delete buffer, keep window open
vim.keymap.set('n', '<leader>q', ':Bdelete<cr>', {})
