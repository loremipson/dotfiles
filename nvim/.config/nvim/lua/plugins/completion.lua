-- mini.nvim is added in plugins/ui.lua
local completion = require 'mini.completion'

completion.setup {
  lsp_completion = {
    process_items = function(items, base)
      return completion.default_process_items(items, base, { kind_priority = { Snippet = 0 } })
    end,
  },
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('user_mini_completion', { clear = true }),
  pattern = 'fff_input',
  callback = function(args)
    vim.b[args.buf].minicompletion_disable = true
  end,
})

vim.keymap.set('i', '<CR>', function()
  local info = vim.fn.complete_info()
  if info.pum_visible == 1 then
    return info.selected == -1 and '<C-n><C-y>' or '<C-y>'
  end
  return MiniPairs and MiniPairs.cr() or '<CR>'
end, { expr = true })

vim.keymap.set('i', '<Esc>', function()
  return vim.fn.pumvisible() == 1 and '<C-e><Esc>' or '<Esc>'
end, { expr = true })
