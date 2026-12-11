vim.pack.add { { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' } }

-- install() skips parsers that are already installed
require('nvim-treesitter').install {
  'vim',
  'vimdoc',
  'bash',
  'make',
  'html',
  'javascript',
  'typescript',
  'tsx',
  'vue',
  'svelte',
  'astro',
  'css',
  'scss',
  'json',
  'regex',
  'comment',
  'prisma',
  'sql',
  'graphql',
  'yaml',
  'markdown',
  'markdown_inline',
  'latex',
  'typst',
  'lua',
  'rust',
  'python',
  'go',
  'gomod',
  'gowork',
  'gosum',
  'gotmpl',
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter_start', { clear = true }),
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
