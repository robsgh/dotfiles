return {
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    version = false,
    build = ':TSUpdate',
    cmd = { 'TSUpdate', 'TSInstall', 'TSLog', 'TSUninstall' },
    branch = 'main',
    opts = {
      ensure_installed = {
        'bash',
        'c',
        'cpp',
        'css',
        'csv',
        'diff',
        'dockerfile',
        'dot',
        'gitcommit',
        'gitignore',
        'go',
        'html',
        'javascript',
        'json',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'proto',
        'python',
        'query',
        'rust',
        'vim',
        'vimdoc',
        'wgsl',
        'zig',
      },
    },
    config = function(_, opts)
      local treesitter = require 'nvim-treesitter'
      treesitter.setup {}

      local function enable(buf)
        if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_buf_is_loaded(buf) then
          return
        end
        if pcall(vim.treesitter.start, buf) and vim.bo[buf].filetype ~= 'ruby' then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      -- Install the preferred parsers, then enable already-open buffers too.
      treesitter.install(opts.ensure_installed):await(function()
        vim.schedule(function()
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            enable(buf)
          end
        end)
      end)

      local available = {}
      for _, lang in ipairs(treesitter.get_available()) do
        available[lang] = true
      end
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(event)
          enable(event.buf)
          local lang = vim.treesitter.language.get_lang(event.match)
          if lang and available[lang] then
            treesitter.install({ lang }):await(function()
              vim.schedule(function()
                enable(event.buf)
              end)
            end)
          end
        end,
      })
    end,
  },
}
