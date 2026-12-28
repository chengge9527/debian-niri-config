-- 通用键位（插件相关的键位在 lua/plugins 中各插件里声明）
local map = vim.keymap.set

-- 保存 / 退出
map('n', '<leader>w', '<cmd>write<CR>', { desc = '保存文件' })
map('n', '<leader>q', '<cmd>quit<CR>', { desc = '退出窗口' })

-- 清除搜索高亮
map('n', '<Esc>', '<cmd>nohlsearch<CR>', { silent = true })

-- 窗口间移动
map('n', '<C-h>', '<C-w>h', { desc = '移动到左侧窗口' })
map('n', '<C-j>', '<C-w>j', { desc = '移动到下方窗口' })
map('n', '<C-k>', '<C-w>k', { desc = '移动到上方窗口' })
map('n', '<C-l>', '<C-w>l', { desc = '移动到右侧窗口' })

-- 分屏
map('n', '<leader>sv', '<C-w>v', { desc = '垂直分屏' })
map('n', '<leader>sh', '<C-w>s', { desc = '水平分屏' })
map('n', '<leader>sc', '<cmd>close<CR>', { desc = '关闭当前窗口' })

-- 终端模式下用 Esc 退出到普通模式
map('t', '<Esc>', '<C-\\><C-n>', { desc = '退出终端模式' })

-- 缓冲区切换
map('n', '<S-h>', '<cmd>bprevious<CR>', { desc = '上一个缓冲区' })
map('n', '<S-l>', '<cmd>bnext<CR>', { desc = '下一个缓冲区' })
map('n', '<leader>bd', '<cmd>bdelete<CR>', { desc = '关闭当前缓冲区' })

-- 视觉模式：缩进后保持选中
map('v', '<', '<gv')
map('v', '>', '>gv')
-- 视觉模式：上下移动选中的行
map('v', 'J', ":m '>+1<CR>gv=gv")
map('v', 'K', ":m '<-2<CR>gv=gv")

-- 翻页 / 搜索时保持光标居中
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')

-- 粘贴时不覆盖系统剪贴板（配合 unnamedplus）
map('x', '<leader>p', '"_dP', { desc = '粘贴且保留剪贴板' })
