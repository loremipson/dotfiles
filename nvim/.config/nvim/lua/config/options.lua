vim.g.mapleader = ' '

local o = vim.o

-- ui
o.updatetime = 200 -- make things that use `CursorHold` feel more responsive
o.cursorline = true
o.number = true
o.relativenumber = true
o.splitright = true
o.splitbelow = true
o.showmode = false
o.signcolumn = 'yes'
o.scrolloff = 8
o.sidescrolloff = 8
o.winborder = 'rounded'
o.pumborder = 'rounded'
o.pumheight = 10
o.confirm = true -- prompt on unsaved changes instead of erroring
o.cmdheight = 0
o.laststatus = 3 -- one global statusline
require('vim._core.ui2').enable { msg = { targets = 'msg' } } -- messages show in a corner float, replaces snacks.notifier

-- indenting
o.expandtab = true
o.tabstop = 2
o.softtabstop = 2
o.shiftwidth = 2
o.smartindent = true
o.wrap = false
o.breakindent = true

-- search
o.ignorecase = true
o.smartcase = true
o.inccommand = 'split'

-- files
o.clipboard = 'unnamed,unnamedplus'
o.swapfile = false
o.undofile = true
o.timeoutlen = 300
o.completeopt = 'menu,menuone,noselect'

-- folds
o.foldmethod = 'expr'
o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
o.foldlevel = 99

vim.opt.shortmess:append 'WcIs' -- no "written", completion, intro, or "search hit BOTTOM" messages
vim.opt.whichwrap:append '<,>,[,],h,l' -- let h/l and arrow keys wrap to prev/next line
