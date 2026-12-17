local function in_latex_reference()
  if vim.bo.filetype ~= 'tex' then
    return false
  end

  local col = vim.api.nvim_win_get_cursor(0)[2]
  local line = vim.api.nvim_get_current_line():sub(1, col)

  local cmd = line:match '\\(%a+)%*?%s*{[^{}]*$'

  if not cmd then
    return false
  end

  cmd = cmd:lower()

  return cmd:match 'ref$' ~= nil or cmd:find('cite', 1, true) ~= nil
end

return {
  { -- Autocompletion
    'saghen/blink.cmp',
    event = 'InsertEnter',
    version = '1.*',

    dependencies = {
      -- Snippet Engine
      {
        'L3MON4D3/LuaSnip',
        version = '2.*',

        build = (function()
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),

        dependencies = {
          { 'rafamadriz/friendly-snippets' },
        },

        config = function()
          local ls = require 'luasnip'

          -- Load friendly-snippets
          require('luasnip.loaders.from_vscode').lazy_load()

          -- Load your own VSCode-style snippets
          require('luasnip.loaders.from_vscode').load {
            paths = { vim.fn.stdpath 'config' .. '/snippets' },
          }

          -- Extend LaTeX snippets to Markdown
          ls.filetype_extend('markdown', { 'tex', 'latex' })

          -- Enable autosnippets
          ls.config.set_config {
            enable_autosnippets = true,
            store_selection_keys = '<C-f>',
          }

          -- Load your LuaSnip snippets
          require('luasnip.loaders.from_lua').lazy_load {
            paths = { vim.fn.stdpath 'config' .. '/luasnippets' },
          }
        end,
      },

      'folke/lazydev.nvim',
    },

    --- @module 'blink.cmp'
    --- @type blink.cmp.Config
    opts = {
      keymap = {
        preset = 'enter',

        -- Manually open completion menu
        ['<C-l>'] = { 'show' },

        -- LuaSnip navigation
        ['<C-j>'] = { 'snippet_forward', 'fallback' },
        ['<C-k>'] = { 'snippet_backward', 'fallback' },
      },

      appearance = {
        nerd_font_variant = 'mono',
      },

      completion = {
        menu = {
          -- Automatically show the menu only for
          -- LaTeX references and citations
          auto_show = function()
            return in_latex_reference()
          end,
        },

        documentation = {
          auto_show = false,
          auto_show_delay_ms = 500,
        },

        list = {
          selection = {
            preselect = true,
            auto_insert = false,
          },
        },

        trigger = {
          show_in_snippet = true,
        },

        -- Show inline suggestions without opening the menu
        ghost_text = {
          enabled = true,
          show_with_selection = true,
          show_without_selection = true,
          show_with_menu = false,
          show_without_menu = true,
        },
      },

      sources = {
        default = {
          'lsp',
          'path',
          'snippets',
          'buffer',
          'lazydev',
        },

        per_filetype = {
          tex = function()
            if in_latex_reference() then
              -- Only VimTeX completions for
              -- references and citations
              return { 'omni' }
            end

            -- Normal completion sources for ghost text
            return {
              'omni',
              'lsp',
              'path',
              'snippets',
              'buffer',
            }
          end,
        },

        providers = {
          lazydev = {
            module = 'lazydev.integrations.blink',
            score_offset = 100,
          },

          omni = {
            override = {
              get_trigger_characters = function()
                return { '{', ':', ',' }
              end,
            },
          },
        },
      },

      snippets = {
        preset = 'luasnip',
      },

      fuzzy = {
        implementation = 'lua',
      },

      signature = {
        enabled = true,
      },
    },
  },
}
