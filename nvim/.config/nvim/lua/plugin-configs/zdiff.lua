local M = {}

function M.setup()
  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('user_zdiff', { clear = true }),
    pattern = 'zdiff',
    callback = function(event)
      local opts = { buffer = event.buf, silent = true }
      vim.keymap.set('n', '<Tab>', '<cmd>ZdiffToggle<cr>', opts)
      vim.keymap.set('n', '<CR>', '<cmd>ZdiffOpen<cr>', opts)
      vim.keymap.set('n', 'R', '<cmd>ZdiffRefresh<cr>', opts)
      vim.keymap.set('n', 'q', '<cmd>bdelete<cr>', opts)
    end,
  })
end

return M
