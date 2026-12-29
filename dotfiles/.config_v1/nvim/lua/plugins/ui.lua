-- 界面相关插件：图标、状态栏、标签栏、文件树、缩进线、键位提示
return {
  -- 图标库（lualine / bufferline / neo-tree / telescope 都会用到）
  {
    'nvim-tree/nvim-web-devicons',
    lazy = true,
    opts = { default = true },
  },

  -- 键位提示：按下 leader 后等待片刻列出可用按键
  -- {
  --   'folke/which-key.nvim',
  --   event = 'VeryLazy',
  --   opts = {
  --     delay = 300,
  --   },
  --   config = function(_, opts)
  --     local wk = require('which-key')
  --     wk.setup(opts)
  --     wk.add({
  --       { '<leader>b', group = '缓冲区' },
  --       { '<leader>c', group = '代码 / LSP' },
  --       { '<leader>f', group = '查找' },
  --       { '<leader>g', group = 'Git' },
  --       { '<leader>s', group = '窗口 / 分屏' },
  --       { '<leader>/', desc = '切换注释' },
  --     })
  --   end,
  -- },

  -- 状态栏
  {
    'nvim-lualine/lualine.nvim',
    lazy = false,
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        theme = 'auto',
        globalstatus = true,
        section_separators = '',
        component_separators = '',
        disabled_filetypes = { statusline = { 'dashboard', 'alpha', 'neo-tree', 'lazy', 'mason' } },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff' },
        lualine_c = { { 'filename', path = 1 }, 'diagnostics' },
        lualine_x = { 'filetype' },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
    },
  },

  -- 顶部缓冲区标签栏
  {
    'akinsho/bufferline.nvim',
    event = 'VeryLazy',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        mode = 'buffers',
        separator_style = 'slant',
        show_buffer_close_icons = false,
        show_close_icon = false,
        always_show_bufferline = false,
        diagnostics = 'nvim_lsp',
        offsets = {
          { filetype = 'neo-tree', text = '文件树', separator = true, text_align = 'left' },
        },
      },
    },
  },

  -- 文件树
  {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    cmd = 'Neotree',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'MunifTanjim/nui.nvim',
      'nvim-tree/nvim-web-devicons',
    },
    keys = {
      { '<leader>e', '<cmd>Neotree toggle<CR>', desc = '文件树开关' },
      { '<leader>ge', '<cmd>Neotree git_status<CR>', desc = 'Git 状态面板' },
    },
    opts = {
      close_if_last_window = true,
      filesystem = {
        filtered_items = {
          hide_dotfiles = false,
          hide_gitignored = false,
          never_show = { '.DS_Store', 'thumbs.db' },
        },
        follow_current_file = { enabled = true },
        hijack_netrw_behavior = 'open_default',
      },
      window = {
        width = 32,
        mappings = {
          ['<space>'] = 'none',
        },
      },
    },
  },

  -- 缩进参考线
  -- {
  --   'lukas-reineke/indent-blankline.nvim',
  --   main = 'ibl',
  --   event = { 'BufReadPost', 'BufNewFile' },
  --   opts = {
  --     indent = { char = '│', tab_char = '│' },
  --     scope = { enabled = true, show_start = false, show_end = false },
  --     exclude = {
  --       filetypes = { 'help', 'alpha', 'dashboard', 'neo-tree', 'lazy', 'mason', 'telescope', 'which-key', 'blink-cmp-menu' },
  --     },
  --   },
  -- },
}
