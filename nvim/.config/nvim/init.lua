-- search in current directory for local config file
vim.o.exrc = true

-- set leader to comma
vim.g.mapleader = ','

-- indentation settings
vim.o.expandtab = true    -- Hitting Tab in insert mode will produce spaces
vim.o.tabstop = 4         -- Number of spaces to use in editing mode.
vim.o.shiftwidth = 2      -- Number of spaces to use for each step of (auto)indent.

vim.o.cinoptions = table.concat({
   '>2s', -- two shiftwidth for "normal" indent (after open-brace, if, for, while, etc.)
   '(s',  -- one shiftwidth after opening parenthesis and newline
   'N-2s', -- no indention for namespace-blocks
}, ',')
vim.o.cindent = true


-- comments autoformatting
vim.opt.formatoptions:remove('r') -- comment leader on 'Enter'
vim.opt.formatoptions:remove('o') -- comment leader on 'o'


-- encoding
vim.o.encoding = 'utf-8'

-- use UNIX fileformat (newline-only line endings)
vim.o.fileformat = unix


-- number formats for Ctrl+A and Ctrl+X
vim.o.nrformats=alpha,octal,hex


-- hybrid line numbering
vim.o.number = true
vim.o.relativenumber = true

 -- show/hide line numbers
vim.keymap.set('n', '<F2>', ':set number! relativenumber!<cr>', {})

-- match highlighting
vim.o.matchpairs = table.concat({vim.o.matchpairs,
   '<:>', -- opening/closing angle brackets
   '=:;', -- assignment pairs
}, ',')


-- show spaces in a disinguishable way
--   tabs as special character
--   trailing spaces as special character
vim.o.list = true
vim.o.listchars = 'tab:▸ ,trail:·,nbsp:⊕'

-- border for floating windows (e.g. lsp-hover)
vim.o.winborder = 'rounded'

-- autocommands
-- remove trailing whitespaces
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
  pattern = { "*" },
  command = [[%s/\s\+$//e]],
})
-- close scratch buffer after completion
vim.api.nvim_create_autocmd({ "CompleteDone" }, {
  pattern = { "*" },
  command = [[pclose]],
})

vim.keymap.set('n', '<leader>cn', ':cn<cr>', {}) -- next
vim.keymap.set('n', '<leader>cp', ':cp<cr>', {}) -- previous
vim.keymap.set('n', '<leader>cc', require('funcs.toggle-quickfix').toggle_quickfix, {}) -- toggle open/close

-- filetypes
vim.filetype.add({extension = {bats = "bash"}})

-- lsp
vim.lsp.enable({'clangd', 'neocmake', 'lemminx', 'ruff', 'ty', 'stylua'})
vim.diagnostic.config({
    underline = false,
    virtual_text = false,
    severity_sort = true,
})

vim.keymap.set('n', '<leader>dn', vim.diagnostic.goto_next)
vim.keymap.set('n', '<leader>dp', vim.diagnostic.goto_prev)
vim.keymap.set('n', '<leader>dq', vim.diagnostic.setqflist)
vim.keymap.set('n', '<leader>ds', vim.diagnostic.open_float)
vim.keymap.set('n', '<leader>de', function() vim.diagnostic.goto_next{ severity = vim.diagnostic.severity.ERROR } end)
vim.keymap.set('n', '<leader>dE', function() vim.diagnostic.goto_prev{ severity = vim.diagnostic.severity.ERROR } end)
vim.keymap.set('n', '<leader>dw', function() vim.diagnostic.goto_next{ severity = vim.diagnostic.severity.WARN } end)
vim.keymap.set('n', '<leader>dW', function() vim.diagnostic.goto_prev{ severity = vim.diagnostic.severity.WARN } end)

vim.keymap.set('n', '<leader>gh', '<cmd>ClangdSwitchSourceHeader<cr>')

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(ev)

        -- Enable completion triggered by <c-x><c-o>
        vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf }
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set('n', '<leader>ii', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', '<leader>io', vim.lsp.buf.implementation, {})
        vim.keymap.set({'n', 'i'}, '<leader>ih', vim.lsp.buf.signature_help, opts)
        vim.keymap.set('n', '<leader>ar', vim.lsp.buf.rename, opts)
        vim.keymap.set({'n', 'v'}, '<leader>aa', vim.lsp.buf.code_action, opts)
        vim.keymap.set({'n', 'v'}, '<leader>af', vim.lsp.buf.format, opts)
  end,
})

-- highlight git conflict markers
vim.keymap.set('n', '<F9>', '/\\(<\\|>\\|=\\||\\)\\{7}<cr>', {})

-- Workaround for python version lookup issue in filetype plugin.
-- See https://github.com/neovim/neovim/issues/20484
vim.g.python3_host_prog = 'python3'
