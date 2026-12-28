-- LSP：mason 安装语言服务器，nvim-lspconfig 配置，blink.cmp 补全
return {
  -- 语言服务器 / 工具的安装管理器
  {
    'mason-org/mason.nvim',
    cmd = 'Mason',
    opts = {
      ui = {
        border = 'rounded',
        icons = {
          package_installed = '✓',
          package_pending = '➜',
          package_uninstalled = '✗',
        },
      },
    },
  },

  -- 让 mason 自动安装并启用常用语言服务器
  {
    'mason-org/mason-lspconfig.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
      'mason-org/mason.nvim',
      'neovim/nvim-lspconfig',
    },
    opts = {
      ensure_installed = {
        'lua_ls',  -- Lua
        'pyright', -- Python
        'bashls',  -- Bash
      },
      automatic_enable = true,
    },
  },

  -- LSP 客户端配置
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      -- 让所有 LSP 客户端带上 blink.cmp 的补全能力（snippet、resolve 等）
      -- 放在这里是为了在服务器启动之前注册（blink.cmp 平时是 InsertEnter 才加载）
      vim.lsp.config('*', {
        capabilities = require('blink.cmp').get_lsp_capabilities(),
      })

      -- 诊断显示方式
      vim.diagnostic.config({
        virtual_text = { spacing = 2, source = 'if_many' },
        severity_sort = true,
        float = { border = 'rounded', source = true },
      })

      -- 服务器配置（0.11+ 原生 vim.lsp.config；其他服务器的默认配置由 nvim-lspconfig 提供）
      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            runtime = { version = 'LuaJIT' },
            diagnostics = { globals = { 'vim' } },
            workspace = {
              checkThirdParty = false,
              library = vim.api.nvim_get_runtime_file('', true),
            },
            telemetry = { enable = false },
            hint = { enable = true },
          },
        },
      })

      -- LSP 生效后的缓冲区键位
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('user_lsp', { clear = true }),
        desc = 'LSP 缓冲区键位',
        callback = function(args)
          local bufnr = args.buf
          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
          end

          map('n', 'gd', vim.lsp.buf.definition, '跳转到定义')
          map('n', 'gD', vim.lsp.buf.declaration, '跳转到声明')
          map('n', 'gr', vim.lsp.buf.references, '查找引用')
          map('n', 'gI', vim.lsp.buf.implementation, '查找实现')
          map('n', 'K', vim.lsp.buf.hover, '查看文档')
          map({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, '代码操作')
          map('n', '<leader>rn', vim.lsp.buf.rename, '重命名符号')
          map('n', '<leader>f', function()
            vim.lsp.buf.format({ async = true })
          end, '格式化代码')
          map('n', '<leader>cd', vim.diagnostic.open_float, '查看当前行诊断')
          map('n', '[d', function()
            vim.diagnostic.jump({ count = -1, float = true })
          end, '上一个诊断')
          map('n', ']d', function()
            vim.diagnostic.jump({ count = 1, float = true })
          end, '下一个诊断')
          map('n', '<leader>cs', vim.lsp.buf.document_symbol, '文档符号')
          map('n', '<leader>cw', vim.lsp.buf.workspace_symbol, '工作区符号')
        end,
      })
    end,
  },

  -- 补全引擎
  {
    'saghen/blink.cmp',
    version = '1.*',
    event = 'InsertEnter',
    dependencies = { 'rafamadriz/friendly-snippets' },
    opts = {
      keymap = { preset = 'default' },
      appearance = { nerd_font_variant = 'mono' },
      completion = {
        documentation = { auto_show = false, auto_show_delay_ms = 200 },
        menu = { border = 'rounded' },
      },
      sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
      fuzzy = { implementation = 'prefer_rust_with_warning' },
    },
    opts_extend = { 'sources.default' },
  },
}
