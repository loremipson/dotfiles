---@type vim.lsp.Config
return {
  settings = {
    yaml = {
      schemaStore = { enable = false, url = '' }, -- use schemastore.nvim instead of the built-in store
      schemas = require('schemastore').yaml.schemas(),
    },
  },
}
