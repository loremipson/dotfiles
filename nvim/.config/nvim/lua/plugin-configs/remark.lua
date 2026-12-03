local M = {}

function M.setup()
  vim.keymap.set({ 'n', 'x' }, '<leader>zc', '<cmd>RemarkComment<cr>', { desc = 'Remark on line or selection' })
  vim.keymap.set('n', '<leader>zf', '<cmd>RemarkComment!<cr>', { desc = 'Remark on file' })
  vim.keymap.set('n', '<leader>zy', '<cmd>RemarkDone<cr>', { desc = 'Copy review to clipboard' })
end

return M
