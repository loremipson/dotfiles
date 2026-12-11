-- vue-language-server refuses to start without a real TypeScript install in typescript.tsdk.
-- Prefer the project's own, then the copy bundled with Mason's typescript-language-server.
local function has_ts(path)
  return vim.uv.fs_stat(path .. '/typescript.js') ~= nil
end

---@type vim.lsp.Config
return {
  init_options = { typescript = {} },
  before_init = function(_, config)
    local workspace = (config.root_dir or '') .. '/node_modules/typescript/lib'
    local mason = vim.fn.expand '$MASON/packages/typescript-language-server/node_modules/typescript/lib'
    local tsdk = has_ts(workspace) and workspace or has_ts(mason) and mason or ''
    config.init_options.typescript.tsdk = tsdk
    if tsdk == '' then
      vim.notify('vue_ls: no TypeScript install found, run `npm i -D typescript` in this project', vim.log.levels.WARN)
    end
  end,
}
