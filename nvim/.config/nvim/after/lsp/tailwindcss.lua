local wrapper = '["\'`]([^"\'`]*).*?["\'`]'

---@type vim.lsp.Config
return {
  settings = {
    tailwindCSS = {
      experimental = {
        -- completions inside cva, cx, cn, clsx, twMerge
        classRegex = {
          { 'cva\\(([^)]*)\\)', wrapper },
          { 'cx\\(([^)]*)\\)', wrapper },
          { 'cn\\(([^)]*)\\)', wrapper },
          { 'clsx\\(([^)]*)\\)', wrapper },
          { 'twMerge\\(([^)]*)\\)', wrapper },
        },
      },
    },
  },
}
