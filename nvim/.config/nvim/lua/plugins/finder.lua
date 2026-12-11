vim.pack.add { 'https://github.com/dmtrKovalenko/fff' }

-- fff handles files and grep; mini.pick + mini.extra handle every other list
require('mini.pick').setup()
require('mini.extra').setup()
vim.ui.select = MiniPick.ui_select

local fff = require 'fff'
local builtin, extra = MiniPick.builtin, MiniExtra.pickers
local function map(lhs, rhs, desc, mode)
  vim.keymap.set(mode or 'n', lhs, rhs, { desc = desc })
end

map('<leader>ff', fff.find_files, 'Find files')
map('<leader>fg', fff.live_grep, 'Live grep')
map('<leader>fw', fff.live_grep_under_cursor, 'Grep word or selection', { 'n', 'x' })
map('<leader>fb', builtin.buffers, 'Buffers')
map('<leader>fh', builtin.help, 'Help tags')
-- resume whichever picker ran last, fff or mini.pick
local last_picker
vim.api.nvim_create_autocmd('User', {
  group = vim.api.nvim_create_augroup('last_picker', { clear = true }),
  pattern = { 'FFFOpen', 'MiniPickStart' },
  callback = function(ev)
    last_picker = ev.match
  end,
})
map('<leader>fr', function()
  if last_picker == 'FFFOpen' then
    fff.resume()
  else
    builtin.resume()
  end
end, 'Resume last picker')
map('<leader>fs', function()
  extra.lsp { scope = 'document_symbol' }
end, 'LSP symbols (buffer)')
map('<leader>fS', function()
  extra.lsp { scope = 'workspace_symbol' }
end, 'LSP symbols (workspace)')
map('<leader>fc', extra.git_commits, 'Git commits')
map('<leader>fy', extra.registers, 'Registers')
map('<leader>f/', function()
  extra.history { scope = '/' }
end, 'Search history')
map('<leader>f:', function()
  extra.history { scope = ':' }
end, 'Command history')

map('<leader>xx', extra.diagnostic, 'Diagnostics')
map('<leader>xd', function()
  extra.diagnostic { scope = 'current' }
end, 'Buffer diagnostics')
map('<leader>xq', function()
  extra.list { scope = 'quickfix' }
end, 'Quickfix list')
map('<leader>xl', function()
  extra.list { scope = 'location' }
end, 'Location list')
