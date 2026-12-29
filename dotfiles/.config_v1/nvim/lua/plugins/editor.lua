-- 编辑增强：模糊查找、语法高亮、自动括号、注释、Git 标记
return {
  -- 模糊查找
  {
    'nvim-telescope/telescope.nvim',
    cmd = 'Telescope',
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      { '<leader>ff', '<cmd>Telescope find_files<CR>', desc = '查找文件' },
      { '<leader>fg', '<cmd>Telescope live_grep<CR>', desc = '全局搜索内容' },
      { '<leader>fb', '<cmd>Telescope buffers<CR>', desc = '查找缓冲区' },
      { '<leader>fr', '<cmd>Telescope oldfiles<CR>', desc = '最近打开的文件' },
      { '<leader>fh', '<cmd>Telescope help_tags<CR>', desc = '查找帮助文档' },
      { '<leader>fk', '<cmd>Telescope keymaps<CR>', desc = '查找键位' },
      { '<leader>fd', '<cmd>Telescope diagnostics<CR>', desc = '诊断列表' },
    },
    opts = {
      defaults = {
        path_display = { 'smart' },
        mappings = {
          i = {
            ['<C-j>'] = 'move_selection_next',
            ['<C-k>'] = 'move_selection_previous',
            ['<Esc>'] = 'close',
          },
        },
      },
      pickers = {
        find_files = { hidden = true },
        live_grep = { additional_args = { '--hidden', '--glob', '!.git/*' } },
      },
    },
  },

  -- 语法高亮 / 缩进（main 分支，0.11+ 使用新 API）
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local parsers = {
        'lua', 'vim', 'vimdoc', 'query', 'regex',
        'bash', 'python', 'c',
        'javascript', 'typescript', 'json',
        'yaml', 'toml', 'markdown', 'markdown_inline', 'diff',
      }

      require('nvim-treesitter').setup({})

      -- 在后台安装缺失的 parser（已安装的会跳过）
      require('nvim-treesitter').install(parsers)

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
        desc = '为支持的文件类型启用 treesitter 高亮与缩进',
        callback = function(args)
          local ft = args.match
          local lang = vim.treesitter.language.get_lang(ft)
          if not lang or not pcall(vim.treesitter.language.add, lang) then
            return
          end
          pcall(vim.treesitter.start, args.buf, lang)
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },

  -- 自动补全括号 / 引号
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {
      check_ts = true,
    },
  },

  -- 快速注释：gcc 行注释、gc 选区注释
  -- {
  --   'numToStr/Comment.nvim',
  --   event = { 'BufReadPost', 'BufNewFile' },
  --   opts = {},
  --   config = function(_, opts)
  --     require('Comment').setup(opts)
  --     vim.keymap.set('n', '<leader>/', 'gcc', { remap = true, desc = '注释当前行' })
  --     vim.keymap.set('x', '<leader>/', 'gc', { remap = true, desc = '注释选中行' })
  --   end,
  -- },

  -- Git 标记与操作
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      signs = {
        add = { text = '▎' },
        change = { text = '▎' },
        delete = { text = '▸' },
        topdelete = { text = '▸' },
        changedelete = { text = '▎' },
        untracked = { text = '▎' },
      },
      on_attach = function(bufnr)
        local gs = require('gitsigns')
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map('n', ']c', function()
          if vim.wo.diff then
            vim.cmd.normal({ ']c', bang = true })
          else
            gs.nav_hunk('next')
          end
        end, '下一个 Git 变更块')
        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal({ '[c', bang = true })
          else
            gs.nav_hunk('prev')
          end
        end, '上一个 Git 变更块')

        map('n', '<leader>gs', gs.stage_hunk, '暂存当前变更块')
        map('v', '<leader>gs', function()
          gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, '暂存选中变更块')
        map('n', '<leader>gr', gs.reset_hunk, '撤销当前变更块')
        map('v', '<leader>gr', function()
          gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, '撤销选中变更块')
        map('n', '<leader>gp', gs.preview_hunk, '预览变更块')
        map('n', '<leader>gb', function()
          gs.blame_line({ full = true })
        end, '查看当前行 Git 记录')
        map('n', '<leader>gd', gs.diffthis, '查看文件差异')
      end,
    },
  },
}
