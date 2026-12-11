-- lspconfig only looks for a project-local TypeScript; also fall back to Mason's and the global one
local function has_ts(path)
  return path ~= '' and vim.uv.fs_stat(path .. '/typescript.js') ~= nil
end

local function global_tsdk()
  local ok, result = pcall(function()
    return vim.system({ 'npm', 'root', '-g' }, { text = true }):wait()
  end)
  local path = ok and result.code == 0 and vim.trim(result.stdout or '') .. '/typescript/lib' or ''
  return has_ts(path) and path or ''
end

local function resolve_tsdk(root_dir)
  local candidates = {
    root_dir and (root_dir .. '/node_modules/typescript/lib') or '',
    vim.fn.expand '$MASON/packages/typescript-language-server/node_modules/typescript/lib',
  }
  for _, path in ipairs(candidates) do
    if has_ts(path) then
      return path
    end
  end
  return global_tsdk()
end

---@type vim.lsp.Config
return {
  before_init = function(_, config)
    local tsdk = resolve_tsdk(config.root_dir)
    config.init_options.typescript.tsdk = tsdk
    if tsdk == '' then
      vim.notify('astro-ls: no TypeScript install found, run `npm i -D typescript` in this project', vim.log.levels.WARN)
    end
  end,
}
