-- Post-install/update build steps for plugins that need them
local builds = {
  fff = function()
    require('fff.download').download_or_build_binary()
  end,
  ['nvim-treesitter'] = function()
    vim.cmd 'TSUpdate'
  end,
}

vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('pack_hooks', { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if builds[name] and (kind == 'install' or kind == 'update') then
      if not ev.data.active then
        vim.cmd.packadd(name)
      end
      builds[name]()
    end
  end,
})
