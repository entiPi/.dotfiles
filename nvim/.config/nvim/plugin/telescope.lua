vim.pack.add{
    {
      src = 'https://github.com/nvim-telescope/telescope.nvim',
      opts = {
          defaults = {
              path_display = {'truncate'},
              sorting_strategy = 'descending',
          }
      },
    },
    'https://github.com/nvim-lua/plenary.nvim',
    'https://github.com/nvim-telescope/telescope-live-grep-args.nvim',
}


--
-- Retrieves current telescope prompt text or empty string if no current prompt.
-- Helps to retain text input that was entered in the wrong prompt when opening the correct one.
--
-- from https://github.com/nvim-telescope/telescope.nvim/issues/2160#issuecomment-2452730363
--
local current_prompt_text = function()
  for _, bufnr in ipairs(vim.fn.tabpagebuflist()) do
    if vim.bo[bufnr].filetype == 'TelescopePrompt' then
      local action_state = require('telescope.actions.state')
      return action_state.get_current_picker(bufnr):_get_prompt()
    end
  end
  return ''
end

--
-- Guess currently open buffer number, ignoring buffers from telescope float.
--
local guess_current_bufnr = function()
  function is_telescope_buf(bufnr)
    return vim.bo[bufnr].filetype == 'TelescopePrompt'
  end

  current_bufnr = vim.fn.bufnr('%')
  if not is_telescope_buf(current_bufnr) then
    return current_bufnr
  end

  alternate_bufnr = vim.fn.bufnr('#')
  if not is_telescope_buf(alternate_bufnr) then
    return alternate_bufnr
  end

  -- as fallback, use first non-telescope buffer and hope for the best
  for _, bufnr in ipairs(vim.fn.tabpagebuflist()) do
    if not is_telescope_buf(bufnr) then
      return bufnr
    end
  end

  return nil
end


local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', function() builtin.find_files({
    default_text = current_prompt_text(), })
  end)
vim.keymap.set('n', '<leader>fs', function()
  builtin.treesitter({
    symbols = { 'function', 'method' },
    symbol_width = 50,
    show_line = false,
    bufnr = guess_current_bufnr(),
    default_text = current_prompt_text() })
  end, { desc = "list functions and methods in telescope" })
vim.keymap.set('n', '<leader>bb', builtin.buffers, {})
vim.keymap.set('n', '<leader>hh', builtin.help_tags, {})
vim.keymap.set('n', '<leader>r',  builtin.resume, {})

vim.keymap.set('n', '<leader>gg', function() require("telescope").extensions.live_grep_args.live_grep_args({
    noremap = true,
    default_text = current_prompt_text(), })
  end)
