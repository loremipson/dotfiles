vim.pack.add {
  'https://github.com/CoreyKaylor/diffbandit.nvim',
  'https://github.com/smnatale/remark.nvim',
}

local map = vim.keymap.set

-- mini.diff: change signs and +/~/- counts; mini.git: branch name and :Git (mini.nvim is added in plugins/ui.lua)
require('mini.diff').setup { view = { style = 'sign', signs = { add = '┃', change = '┃', delete = '_' } } }
require('mini.git').setup()
map('n', '<leader>gi', MiniDiff.toggle_overlay, { desc = 'Toggle inline diff' })

-- inline blame for the cursor line; blames the buffer's text so unsaved edits don't shift lines
local blame_ns = vim.api.nvim_create_namespace 'inline_blame'
local blame_on = false

local function show_blame()
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_clear_namespace(buf, blame_ns, 0, -1)
  local file = vim.api.nvim_buf_get_name(buf)
  if not blame_on or file == '' or vim.bo[buf].buftype ~= '' then
    return
  end
  local line = vim.fn.line '.'
  local cmd = { 'git', 'blame', '--porcelain', '-L', line .. ',' .. line, '--contents', '-', '--', file }
  local stdin = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  vim.system(
    cmd,
    { cwd = vim.fs.dirname(file), stdin = stdin, text = true },
    vim.schedule_wrap(function(res)
      if res.code ~= 0 or vim.api.nvim_get_current_buf() ~= buf or vim.fn.line '.' ~= line then
        return
      end
      local text = 'Not committed yet'
      if not res.stdout:match '^0+ ' then
        local author = res.stdout:match '\nauthor (.-)\n'
        local time = tonumber(res.stdout:match '\nauthor%-time (%d+)')
        local summary = res.stdout:match '\nsummary (.-)\n'
        text = ('%s, %s - %s'):format(author, os.date('%Y-%m-%d', time), summary)
      end
      vim.api.nvim_buf_set_extmark(buf, blame_ns, line - 1, 0, {
        virt_text = { { '    ' .. text, 'Comment' } },
        virt_text_pos = 'eol',
      })
    end)
  )
end

vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorMoved', 'BufEnter' }, {
  group = vim.api.nvim_create_augroup('inline_blame', { clear = true }),
  callback = function(ev)
    if ev.event == 'CursorHold' then
      show_blame()
    else
      vim.api.nvim_buf_clear_namespace(ev.buf, blame_ns, 0, -1)
    end
  end,
})

map('n', '<leader>tb', function()
  blame_on = not blame_on
  show_blame()
end, { desc = 'Toggle inline blame' })

-- diffbandit: multi-file diff review and commit panel
require('diffbandit').setup {
  actions = { keys = { toggle_stage = '<leader>gs' } },
  git = { panel = { width = 30, view = 'tree' } },
}
map('n', '<leader>gd', '<cmd>DiffBanditGit<cr>', { desc = 'Diff (uncommitted)' })
map('n', '<leader>gD', '<cmd>DiffBanditGit --base main<cr>', { desc = 'Diff (vs main)' })
map('n', '<leader>gp', '<cmd>DiffBanditCommitPanel<cr>', { desc = 'Commit panel' })

-- remark: review comments
map({ 'n', 'x' }, '<leader>gc', '<cmd>RemarkComment<cr>', { desc = 'Remark on line or selection' })
map('n', '<leader>gf', '<cmd>RemarkComment!<cr>', { desc = 'Remark on file' })
map('n', '<leader>gy', '<cmd>RemarkDone<cr>', { desc = 'Copy review to clipboard' })
