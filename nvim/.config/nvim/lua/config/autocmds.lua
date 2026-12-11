local function autocmd(event, opts)
  opts.group = vim.api.nvim_create_augroup(opts.group, { clear = false })
  vim.api.nvim_create_autocmd(event, opts)
end

autocmd('TextYankPost', {
  group = 'highlight_yank',
  callback = function()
    vim.hl.hl_op { timeout = 200 }
  end,
})

autocmd('FileType', { group = 'help_vsplit', pattern = 'help', command = 'wincmd L' })

autocmd('VimResized', { group = 'resize_splits', command = 'wincmd =' })

-- cursorline only in the active window
autocmd({ 'WinEnter', 'BufEnter' }, {
  group = 'active_cursorline',
  callback = function()
    vim.opt_local.cursorline = true
  end,
})
autocmd({ 'WinLeave', 'BufLeave' }, {
  group = 'active_cursorline',
  callback = function()
    vim.opt_local.cursorline = false
  end,
})

autocmd('ColorScheme', {
  group = 'popup_border_highlight',
  callback = function()
    vim.api.nvim_set_hl(0, 'PmenuBorder', { link = 'FloatBorder' })
  end,
})
