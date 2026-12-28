-- lazy.nvim 引导与初始化
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local repo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable', repo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { '安装 lazy.nvim 失败：\n', 'ErrorMsg' },
      { out, 'WarningMsg' },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  spec = {
    { import = 'plugins' },
  },
  install = { colorscheme = { 'tokyonight' } },
  checker = { enabled = false }, -- 不自动检查更新，手动 :Lazy update
  change_detection = { notify = false },
  ui = { border = 'rounded' },
}, {
  root = vim.fn.stdpath('data') .. '/lazy',
  lockfile = vim.fn.stdpath('config') .. '/lazy-lock.json',
})
