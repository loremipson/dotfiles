local map = vim.keymap.set

map('i', 'jj', '<Esc>')

-- 'shortmess' W still prints the file info line, so silence :w entirely
map('ca', 'w', function()
  return (vim.fn.getcmdtype() == ':' and vim.fn.getcmdline() == 'w') and 'silent write' or 'w'
end, { expr = true })

map('n', '<leader>us', function()
  require('ui.status_info').open()
end, { desc = 'Show status details' })

-- toggles
local function toggle(lhs, name, fn)
  map('n', lhs, fn, { desc = 'Toggle ' .. name })
end
local function toggle_opt(lhs, name)
  toggle(lhs, name, function()
    vim.wo[name] = not vim.wo[name]
  end)
end

toggle_opt('<leader>ts', 'spell')
toggle_opt('<leader>tw', 'wrap')
toggle_opt('<leader>tl', 'number')
toggle_opt('<leader>tL', 'relativenumber')
toggle('<leader>tc', 'conceal', function()
  vim.wo.conceallevel = vim.wo.conceallevel > 0 and 0 or 2
end)
toggle('<leader>tB', 'dark background', function()
  vim.o.background = vim.o.background == 'dark' and 'light' or 'dark'
end)
toggle('<leader>tD', 'diagnostics', function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end)
toggle('<leader>th', 'inlay hints', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = 0 }, { bufnr = 0 })
end)
toggle('<leader>tT', 'treesitter', function()
  if vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] then
    vim.treesitter.stop()
  else
    vim.treesitter.start()
  end
end)
