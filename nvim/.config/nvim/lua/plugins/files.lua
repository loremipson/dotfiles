require('mini.files').setup()

vim.keymap.set('n', '-', function()
  if MiniFiles.close() then
    return
  end
  local path = vim.api.nvim_buf_get_name(0)
  MiniFiles.open(path ~= '' and path or nil)
end, { desc = 'Toggle file explorer' })
