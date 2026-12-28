# Neovim 配置说明

适用版本：Neovim 0.13.0（安装在 `~/.local/opt/nvim`，命令在 `~/.local/bin/nvim`）。

## 目录结构

```
~/.config/nvim/
├── init.lua                 # 入口：依次加载 core/ 下的模块
├── lazy-lock.json           # 插件版本锁定文件（自动生成）
├── README.md
└── lua/
    ├── core/
    │   ├── options.lua      # 编辑器选项（行号、缩进、搜索、剪贴板、撤销等）
    │   ├── keymaps.lua      # 通用键位（leader = 空格）
    │   ├── autocmds.lua     # 自动命令（复制高亮、恢复光标、按文件类型缩进等）
    │   └── lazy.lua         # lazy.nvim 引导与初始化
    └── plugins/
        ├── colorscheme.lua  # tokyonight 主题
        ├── ui.lua           # 状态栏、标签栏、文件树、缩进线、which-key 等
        ├── editor.lua       # Telescope、Treesitter、自动括号、注释、Gitsigns
        └── lsp.lua          # Mason、nvim-lspconfig、blink.cmp
```

## 插件一览

| 类别 | 插件 |
| --- | --- |
| 插件管理 | lazy.nvim |
| 主题 | tokyonight.nvim |
| 状态栏 / 标签栏 | lualine.nvim、bufferline.nvim、nvim-web-devicons |
| 文件树 | neo-tree.nvim |
| 模糊查找 | telescope.nvim |
| 语法高亮 / 缩进 | nvim-treesitter（main 分支） |
| LSP | nvim-lspconfig、mason.nvim、mason-lspconfig.nvim |
| 语言服务器 | lua_ls、pyright、bashls |
| 补全 | blink.cmp、friendly-snippets |
| 编辑增强 | nvim-autopairs、Comment.nvim、indent-blankline.nvim、which-key.nvim |
| Git | gitsigns.nvim |

## 常用键位（leader = 空格）

| 键位 | 作用 |
| --- | --- |
| `<Space>w` / `<Space>q` | 保存 / 退出窗口 |
| `<Esc>` | 清除搜索高亮 |
| `<Space>e` | 文件树开关（`<Space>ge` 打开 Git 状态面板） |
| `<Space>ff` / `<Space>fg` / `<Space>fb` | 查找文件 / 全局搜索 / 查找缓冲区 |
| `<Space>fr` / `<Space>fh` / `<Space>fk` / `<Space>fd` | 最近文件 / 帮助 / 键位 / 诊断列表 |
| `<Space>/` | 切换注释（普通 / 可视模式） |
| `<Space>bd` | 关闭当前缓冲区 |
| `Shift-h` / `Shift-l` | 上一个 / 下一个缓冲区 |
| `Ctrl-h/j/k/l` | 在窗口之间移动 |
| `<Space>sv` / `<Space>sh` / `<Space>sc` | 垂直分屏 / 水平分屏 / 关闭窗口 |
| `gd` / `gD` / `gr` / `gI` / `K` | 定义 / 声明 / 引用 / 实现 / 文档（LSP） |
| `<Space>ca` / `<Space>rn` | 代码操作 / 重命名符号 |
| `<Space>f` | 格式化代码 |
| `[d` / `]d` / `<Space>cd` | 上一个诊断 / 下一个诊断 / 查看当前行诊断 |
| `<Space>cs` / `<Space>cw` | 文档符号 / 工作区符号 |
| `[c` / `]c` | 上一个 / 下一个 Git 变更块 |
| `<Space>gs` / `<Space>gr` / `<Space>gp` / `<Space>gb` / `<Space>gd` | 暂存 / 撤销 / 预览变更块，查看行 Git 记录，查看文件差异 |

补全（blink.cmp，默认 keymap）：`Ctrl-Space` 打开菜单，`Ctrl-n` / `Ctrl-p` 选择，`Ctrl-y` 确认，`Ctrl-e` 关闭。

## 常用命令

- `:Lazy` 打开插件管理界面；`:Lazy sync` 安装/更新插件；`:Lazy update` 更新
- `:Mason` 打开语言服务器管理界面
- `:TSInstall <语言>` / `:TSUpdate` 安装 / 更新 treesitter 解析器
- `:checkhealth` 环境检查

## 说明

- 编辑 `lua/plugins/*.lua` 后重启 Neovim 即可生效；新增插件后运行 `:Lazy sync`。
- 当前终端若没有 Nerd Font，图标可能显示为方块，不影响功能；安装 Nerd Font 字体即可正常显示。
- 系统没有 `xclip` / `wl-copy` 时，剪贴板会通过 OSC 52 与终端交互（需要终端支持）。
- 语言服务器安装在 `~/.local/share/nvim/mason`；treesitter 解析器在 `~/.local/share/nvim/site`。
