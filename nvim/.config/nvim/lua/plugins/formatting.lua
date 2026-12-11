vim.pack.add { 'https://github.com/stevearc/conform.nvim' }

local conform = require 'conform'
local web = { 'oxfmt', 'prettierd', 'prettier', stop_after_first = true } -- first one available wins

conform.setup {
  formatters_by_ft = {
    lua = { 'stylua' },
    javascript = web,
    typescript = web,
    javascriptreact = web,
    typescriptreact = web,
    vue = web,
    astro = web,
    svelte = web,
    html = web,
    css = web,
    scss = web,
    json = web,
    jsonc = web,
    yaml = web,
    markdown = web,
    graphql = web,
    rust = function(bufnr)
      return vim.fs.root(bufnr, { 'Dioxus.toml' }) and { 'rustfmt', 'dxfmt' } or { 'rustfmt' }
    end,
    python = { 'ruff_format', 'ruff_organize_imports' },
    go = { 'goimports', 'gofumpt' },
    sh = { 'shfmt' },
  },
  formatters = {
    dxfmt = { command = 'dx', args = { 'fmt', '--file', '$FILENAME' }, stdin = false },
  },
  format_on_save = { timeout_ms = 2500, lsp_format = 'fallback' },
}

vim.keymap.set({ 'n', 'v' }, '<leader>F', function()
  conform.format { timeout_ms = 2500, lsp_format = 'fallback' }
end, { desc = 'Format file or range' })

vim.api.nvim_create_autocmd('BufWritePre', {
  group = vim.api.nvim_create_augroup('eslint_fix_on_save', { clear = true }),
  pattern = { '*.ts', '*.tsx', '*.js', '*.jsx', '*.vue', '*.svelte', '*.astro' },
  callback = function(args)
    if #vim.lsp.get_clients { bufnr = args.buf, name = 'eslint' } > 0 and vim.fn.exists ':LspEslintFixAll' == 2 then
      vim.cmd 'LspEslintFixAll'
    end
  end,
})
