vim.pack.add { 'https://github.com/nvim-mini/mini.nvim' }

require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

require('mini.indentscope').setup { draw = { animation = require('mini.indentscope').gen_animation.none() } }
vim.keymap.set('n', '<leader>tg', function()
  vim.g.miniindentscope_disable = not vim.g.miniindentscope_disable
end, { desc = 'Toggle indent scope' })

local function keywords(words)
  return vim.tbl_map(function(word)
    return '%f[%w]()' .. word .. '()%f[%W]'
  end, words)
end

require('mini.hipatterns').setup {
  highlighters = {
    fixme = { pattern = keywords { 'FIX', 'FIXME', 'BUG', 'FIXIT', 'ISSUE' }, group = 'MiniHipatternsFixme' },
    hack = { pattern = keywords { 'HACK' }, group = 'MiniHipatternsHack' },
    todo = { pattern = keywords { 'TODO' }, group = 'MiniHipatternsTodo' },
    note = { pattern = keywords { 'NOTE', 'INFO', 'HINT' }, group = 'MiniHipatternsNote' },
    warn = { pattern = keywords { 'WARN', 'WARNING', 'XXX' }, group = 'DiagnosticWarn' },
    perf = { pattern = keywords { 'PERF', 'OPTIM', 'PERFORMANCE', 'OPTIMIZE' }, group = 'DiagnosticInfo' },
    test = { pattern = keywords { 'TEST', 'TESTING', 'PASSED', 'FAILED' }, group = 'DiagnosticHint' },
  },
}

local clue = require 'mini.clue'
clue.setup {
  triggers = {
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },
    { mode = { 'n', 'x' }, keys = 'g' },
  },
  clues = {
    clue.gen_clues.square_brackets(),
    clue.gen_clues.g(),
    { mode = 'n', keys = '<Leader>f', desc = '+Find' },
    { mode = 'n', keys = '<Leader>l', desc = '+LSP' },
    { mode = 'n', keys = '<Leader>x', desc = '+Diagnostics' },
    { mode = 'n', keys = '<Leader>t', desc = '+Toggle' },
    { mode = 'n', keys = '<Leader>u', desc = '+Utilities' },
    { mode = 'n', keys = '<Leader>o', desc = '+OpenCode' },
    { mode = 'n', keys = '<Leader>r', desc = '+Rust' },
    { mode = { 'n', 'x' }, keys = '<Leader>z', desc = '+Diff / Review' },
  },
  window = { delay = 300, config = { width = 'auto' } },
}

-- LSP keymaps are buffer-local, so re-register triggers once they exist
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('user_mini_clue', { clear = true }),
  callback = function(args)
    vim.schedule(function()
      clue.ensure_buf_triggers(args.buf)
    end)
  end,
})
