-- Neovim 配置入口
-- 目录结构:
--   lua/core/     基础设置（选项、键位、自动命令、插件管理器引导）
--   lua/plugins/  插件声明，每个文件返回 lazy.nvim 的 spec 列表

require('core.options')
require('core.keymaps')
require('core.autocmds')
require('core.lazy')
