vim.pack.add {
  { src = 'https://github.com/mrcjkb/rustaceanvim', version = vim.version.range '9' },
  'https://github.com/MaximilianLloyd/tw-values.nvim',
}

-- Rust: rustaceanvim starts rust-analyzer itself, so it skips vim.lsp.config('*')
vim.g.rustaceanvim = {
  server = {
    capabilities = require('mini.completion').get_lsp_capabilities(),
    on_attach = function(_, bufnr)
      local function map(lhs, cmd, desc)
        vim.keymap.set('n', lhs, function()
          vim.cmd.RustLsp(cmd)
        end, { buffer = bufnr, desc = 'Rust: ' .. desc })
      end
      map('<leader>la', 'codeAction', 'code action (grouped)')
      map('<leader>rr', 'runnables', 'runnables')
      map('<leader>rd', 'debuggables', 'debuggables')
      map('<leader>rm', 'expandMacro', 'expand macro')
      map('<leader>rc', 'openCargo', 'open Cargo.toml')
    end,
    default_settings = {
      ['rust-analyzer'] = {
        checkOnSave = true,
        check = { command = 'clippy', allTargets = false, extraArgs = { '--no-deps' } },
      },
    },
  },
}

-- Tailwind
require('tw-values').setup {
  show_unknown_classes = true,
  focus_preview = false,
  copy_register = '',
  keymaps = { copy = '<C-y>' },
}
vim.keymap.set('n', '<leader>lt', '<cmd>TWValues<cr>', { desc = 'Show Tailwind CSS values' })
