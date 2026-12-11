vim.pack.add {
  'https://github.com/JoosepAlviste/nvim-ts-context-commentstring', -- JSX-aware `gc`
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/m4xshen/hardtime.nvim',
}

-- mini.nvim is added in plugins/ui.lua
require('mini.ai').setup { n_lines = 500 }
require('mini.pairs').setup()
require('mini.jump').setup()

require('mini.surround').setup {
  mappings = { add = 'ys', delete = 'ds', replace = 'cs' },
  search_method = 'cover_or_next',
}
-- nvim-surround style: S in visual, yss for the whole line
vim.keymap.del('x', 'ys')
vim.keymap.set('x', 'S', [[:<C-u>lua MiniSurround.add('visual')<CR>]], { silent = true })
vim.keymap.set('n', 'yss', 'ys_', { remap = true })

require('hardtime').setup {
  hints = {
    ['[kj][%^_]'] = false,
    ['j[%^_]'] = {
      message = function(key)
        return 'Use <CR> or + instead of ' .. key
      end,
      length = 2,
    },
  },
}
vim.keymap.set('n', '<leader>tH', function()
  require('hardtime').toggle()
end, { desc = 'Toggle Hardtime' })
