-- <C-hjkl> moves between nvim splits and the surrounding Rex or tmux panes
if vim.env.REX_SESSION then
  vim.pack.add { 'https://github.com/baggiponte/rex-navigator.nvim' }
  require('rex-navigator').setup()
  return
end

vim.pack.add { 'https://github.com/numToStr/Navigator.nvim' }
require('Navigator').setup { auto_save = 'current' }

for key, dir in pairs { h = 'Left', j = 'Down', k = 'Up', l = 'Right' } do
  vim.keymap.set('n', '<C-' .. key .. '>', function()
    vim.cmd('Navigator' .. dir)
    vim.cmd.redrawstatus()
  end, { desc = 'Navigate ' .. dir:lower() })
end
