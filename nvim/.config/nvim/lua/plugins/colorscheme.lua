vim.pack.add {
  'https://github.com/webhooked/kanso.nvim',
  'https://github.com/metalelf0/black-metal-theme-neovim',
  'https://github.com/AvengeMedia/base46',
  'https://github.com/casedami/neomodern.nvim',
  'https://github.com/loctvl842/monokai-pro.nvim',
}

local themes = require 'util.theme-picker'
themes.load()
vim.keymap.set('n', '<leader>cs', themes.pick, { desc = 'Color scheme picker' })
