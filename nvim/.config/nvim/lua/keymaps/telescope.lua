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

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', function() builtin.find_files({ default_text = current_prompt_text(), }) end)
vim.keymap.set('n', '<leader>bb', builtin.buffers, {})
vim.keymap.set('n', '<leader>hh', builtin.help_tags, {})
vim.keymap.set('n', '<leader>r',  builtin.resume, {})

vim.keymap.set('n', '<leader>gg', function() require("telescope").extensions.live_grep_args.live_grep_args({ noremap = true, default_text = current_prompt_text(), }) end)
