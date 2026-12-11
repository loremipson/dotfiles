vim.pack.add {
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
  'https://github.com/b0o/SchemaStore.nvim',
}

require('mason').setup()
-- Mason package names, not lspconfig names
require('mason-tool-installer').setup {
  ensure_installed = {
    -- language servers
    'astro-language-server',
    'biome',
    'css-lsp',
    'docker-compose-language-service',
    'dockerfile-language-server',
    'emmet-language-server',
    'eslint-lsp',
    'gopls',
    'graphql-language-service-cli',
    'html-lsp',
    'json-lsp',
    'lua-language-server',
    'oxlint',
    'prisma-language-server',
    'pyright',
    'ruff',
    'svelte-language-server',
    'tailwindcss-language-server',
    'vtsls',
    'vue-language-server',
    'yaml-language-server',
    -- formatters, linters, debuggers
    'oxfmt',
    'prettier',
    'stylua',
    'goimports',
    'gofumpt',
    'staticcheck',
    'shfmt',
    'codelldb',
  },
}

-- Server defaults come from nvim-lspconfig; overrides live in after/lsp/<name>.lua
vim.lsp.config('*', { capabilities = require('mini.completion').get_lsp_capabilities() })
vim.lsp.enable {
  'astro',
  'biome',
  'cssls',
  'docker_compose_language_service',
  'dockerls',
  'emmet_language_server',
  'eslint',
  'gopls',
  'graphql',
  'html',
  'jsonls',
  'lua_ls',
  'oxlint',
  'prismals',
  'pyright',
  'ruff',
  'svelte',
  'tailwindcss',
  'tsc_native',
  'vtsls',
  'vue_ls',
  'yamlls',
}

local icons = require('icons').diagnostics
local sev = vim.diagnostic.severity
vim.diagnostic.config {
  signs = {
    text = {
      [sev.ERROR] = icons.ERROR,
      [sev.WARN] = icons.WARN,
      [sev.HINT] = icons.HINT,
      [sev.INFO] = icons.INFO,
    },
  },
  virtual_text = false, -- tiny-inline-diagnostic draws these
  severity_sort = true,
  float = { source = true },
}

vim.keymap.set('n', '<leader>lI', function()
  require('ui.lsp_info').open(vim.lsp.get_clients(), 'LSP Clients (all)')
end, { desc = 'Show all LSP clients' })

-- Built-in defaults already cover K, grn, gra, grr, gri, grt, gO, [d, ]d
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('user_lsp_attach', { clear = true }),
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    local buf = args.buf
    local function map(lhs, rhs, desc, mode)
      vim.keymap.set(mode or 'n', lhs, rhs, { buffer = buf, desc = desc })
    end
    local function pick(scope)
      return function()
        MiniExtra.pickers.lsp { scope = scope }
      end
    end

    map('gd', pick 'definition', 'LSP definitions')
    map('gR', pick 'references', 'LSP references')
    map('gi', pick 'implementation', 'LSP implementations')
    map('gt', pick 'type_definition', 'LSP type definitions')
    map('gD', vim.lsp.buf.declaration, 'Go to declaration')
    map('<leader>ln', vim.lsp.buf.rename, 'Rename')
    map('<leader>d', vim.diagnostic.open_float, 'Line diagnostics')
    map('<leader>lr', '<cmd>lsp restart<cr>', 'Restart LSP')
    map('<leader>li', function()
      require('ui.lsp_info').open(vim.lsp.get_clients { bufnr = buf }, 'LSP Clients (buffer)')
    end, 'Show LSP clients (buffer)')
    -- rustaceanvim maps its own grouped code action here
    if client.name ~= 'rust-analyzer' then
      map('<leader>la', function()
        require('tiny-code-action').code_action()
      end, 'Code action', { 'n', 'x' })
    end

    if client:supports_method 'textDocument/documentHighlight' then
      local group = vim.api.nvim_create_augroup('lsp_document_highlight_' .. buf, { clear = true })
      vim.api.nvim_create_autocmd('CursorHold', { group = group, buffer = buf, callback = vim.lsp.buf.document_highlight })
      vim.api.nvim_create_autocmd({ 'CursorMoved', 'InsertEnter' }, {
        group = group,
        buffer = buf,
        callback = vim.lsp.buf.clear_references,
      })
    end
  end,
})
