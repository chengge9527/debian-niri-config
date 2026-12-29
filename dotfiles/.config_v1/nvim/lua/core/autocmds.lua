-- 自动命令
local augroup = vim.api.nvim_create_augroup('user_core', { clear = true })

-- 复制时短暂高亮
vim.api.nvim_create_autocmd('TextYankPost', {
  group = augroup,
  desc = '复制后高亮选区',
  callback = function()
    if vim.hl and vim.hl.hl_op then
      vim.hl.hl_op({ timeout = 150 })
    else
      vim.highlight.on_yank({ timeout = 150 })
    end
  end,
})

-- 打开文件时恢复到上次离开时的光标位置
vim.api.nvim_create_autocmd('BufReadPost', {
  group = augroup,
  desc = '恢复上次光标位置',
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- 部分语言使用 2 空格缩进
vim.api.nvim_create_autocmd('FileType', {
  group = augroup,
  desc = '按文件类型设置缩进',
  pattern = {
    'lua', 'yaml', 'yml', 'json', 'jsonc', 'html', 'css', 'scss',
    'javascript', 'javascriptreact', 'typescript', 'typescriptreact',
    'markdown', 'sh', 'bash', 'zsh', 'toml',
  },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- Go 使用制表符
-- vim.api.nvim_create_autocmd('FileType', {
--   group = augroup,
--   desc = 'Go 使用 Tab 缩进',
--   pattern = 'go',
--   callback = function()
--     vim.opt_local.expandtab = false
--     vim.opt_local.shiftwidth = 4
--     vim.opt_local.tabstop = 4
--     vim.opt_local.softtabstop = 4
--   end,
-- })

-- 打开帮助窗口时用 q 关闭
-- vim.api.nvim_create_autocmd('FileType', {
--   group = augroup,
--   pattern = 'help',
--   callback = function(args)
--     vim.keymap.set('n', 'q', '<cmd>close<CR>', { buffer = args.buf, silent = true, desc = '关闭帮助' })
--   end,
-- })
