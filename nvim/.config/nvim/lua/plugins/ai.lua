vim.pack.add { 'https://github.com/NickvanDyke/opencode.nvim' }

vim.g.opencode_opts = { server = { enabled = 'tmux', tmux = {} } }

local opencode = require 'opencode'
local map = vim.keymap.set

map({ 'n', 'x' }, '<leader>oa', function()
  opencode.ask '@this: '
end, { desc = 'Ask opencode' })
map({ 'n', 'x' }, '<leader>os', opencode.select, { desc = 'Select opencode...' })
map({ 'n', 'x' }, 'go', function()
  return opencode.operator '@this '
end, { desc = 'Add range to opencode', expr = true })
map('n', 'goo', function()
  return opencode.operator '@this ' .. '_'
end, { desc = 'Add line to opencode', expr = true })
map('n', '<S-C-u>', function()
  opencode.command 'session.half.page.up'
end, { desc = 'Scroll opencode up' })
map('n', '<S-C-d>', function()
  opencode.command 'session.half.page.down'
end, { desc = 'Scroll opencode down' })
