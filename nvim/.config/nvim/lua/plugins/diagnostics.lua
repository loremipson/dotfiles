vim.pack.add {
  'https://github.com/rachartier/tiny-inline-diagnostic.nvim',
  'https://github.com/dmmulroy/ts-error-translator.nvim',
}

require('tiny-inline-diagnostic').setup {
  preset = 'modern',
  options = {
    multilines = { enabled = true },
    show_source = { enabled = false },
  },
}

require('ts-error-translator').setup {
  auto_attach = true,
  servers = { 'astro', 'svelte', 'vue_ls', 'vtsls', 'tsc_native' },
}
