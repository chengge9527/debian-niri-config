-- 基础编辑器选项
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local opt = vim.opt

-- 界面
opt.number = true
opt.relativenumber = true
opt.termguicolors = true
opt.signcolumn = 'yes'
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.splitright = true
opt.splitbelow = true
opt.showmode = false -- 模式已由 lualine 显示
opt.laststatus = 3     -- 全局状态栏
opt.pumheight = 12
opt.mouse = 'a'
opt.winborder = 'rounded' -- 浮窗统一圆角边框（Neovim 0.11+）
opt.fillchars = { eob = ' ' }

-- 搜索
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- 缩进（默认 4 空格，部分语言在 autocmds.lua 中覆盖）
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.autoindent = true
opt.smartindent = true
opt.breakindent = true

-- 文件 / 撤销
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200
opt.timeoutlen = 400
opt.confirm = true -- 有未保存修改时询问而不是直接报错

local undodir = vim.fn.stdpath('state') .. '/undo'
if vim.fn.isdirectory(undodir) == 0 then
  vim.fn.mkdir(undodir, 'p')
end
opt.undodir = undodir

-- 补全菜单
opt.completeopt = 'menu,menuone,noselect'
opt.wildmode = 'longest:full,full'

-- 剪贴板：有系统剪贴板工具就用系统工具，否则回退到 OSC 52
-- （OSC 52 需要终端支持，常见于 kitty / WezTerm / Alacritty / iTerm2 / Windows Terminal / 较新的 SSH 客户端）
if
  vim.fn.executable('xclip') == 0
  and vim.fn.executable('xsel') == 0
  and vim.fn.executable('wl-copy') == 0
  and vim.fn.executable('pbcopy') == 0
then
  local osc52 = require('vim.ui.clipboard.osc52')
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = { ['+'] = osc52.copy('+'), ['*'] = osc52.copy('*') },
    paste = { ['+'] = osc52.paste('+'), ['*'] = osc52.paste('*') },
  }
end
opt.clipboard = 'unnamedplus'
