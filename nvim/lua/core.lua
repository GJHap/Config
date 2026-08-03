vim.opt.cursorline = true
vim.opt.expandtab = true
vim.opt.fillchars = { fold = ' ', foldopen = '', foldclose = '' }
vim.opt.foldcolumn = '1'
vim.opt.foldmethod = 'expr'
vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldlevel = 99
vim.opt.foldtext = 'getline(v:foldstart)'
vim.opt.mouse = 'a'
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.shiftwidth = 3
vim.opt.showmode = false
vim.opt.softtabstop = 3
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.swapfile = false
vim.opt.termguicolors = true
vim.opt.cmdheight = 0

vim.g.mapleader = ' '

local nnoremap = require('util').nnoremap
local vnoremap = require('util').vnoremap

nnoremap('<Leader>|', '<Cmd>vsplit<CR>', { desc = 'Split Column' })
nnoremap('<Leader>-', '<Cmd>split<CR>', { desc = 'Split Row' })

nnoremap('<Leader>cl', ':normal gcc<CR>', { desc = 'Comment Current Line' })
vnoremap('<Leader>cl', ':normal gcc<CR>', { desc = 'Comment Range' })

nnoremap('<Leader>hq', '<Cmd>nohlsearch<CR>', { desc = 'Disable Search Highlight' })

nnoremap(']t', '<Cmd>tabnext<CR>', { desc = 'Next Tab' })
nnoremap('[t', '<Cmd>tabprev<CR>', { desc = 'Previous Tab' })

nnoremap('<Leader>crp', function()
   vim.fn.setreg('+', vim.fn.expand('%:~:.'))
end, { desc = 'Copy relative path to clipboard' })

nnoremap('<Leader>cap', function()
   vim.fn.setreg('+', vim.fn.expand('%:p'))
end, { desc = 'Copy absolute path to clipboard' })
