-- Teach cssls about Tailwind v4 at-rules (@theme, @apply, ...)
local tailwind_data = vim.fn.stdpath 'config' .. '/data/tailwind.css-data.json'

---@type vim.lsp.Config
return {
  on_init = function(client)
    client:notify('css/customDataChanged', { { vim.uri_from_fname(tailwind_data) } })
  end,
}
