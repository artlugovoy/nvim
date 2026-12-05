return {
  'saghen/blink.cmp',
  version = '1.*',
  event = { "InsertEnter", "CmdlineEnter" },
  dependencies = {
    'rafamadriz/friendly-snippets',
    'kitagry/vs-snippets',
    'zbirenbaum/copilot.lua',
    'giuxtaposition/blink-cmp-copilot',
  },
  config = function()
    local utils = require('utils')

    require('blink.cmp').setup({
      keymap = {
        preset = 'enter',
        ['<Tab>'] = {
          'select_next',
          'snippet_forward',
          function(cmp)
            if utils.has_words_before() then return cmp.show() end
          end,
          'fallback'
        },
        ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
        ['<C-j>'] = { 'select_next', 'fallback' },
        ['<C-k>'] = { 'select_prev', 'fallback' },
        ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
        ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
        ['<C-Space>'] = { 'show', 'show_documentation', 'hide_documentation' },
        ['<C-e>'] = { 'hide', 'fallback' },
        ['<CR>'] = { 'accept', 'fallback' },
        ['<C-y>'] = { 'accept', 'fallback' },
      },

      appearance = {
        nerd_font_variant = 'mono'
      },

      sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer', 'copilot' },
        providers = {
          snippets = {
            opts = {
              search_paths = {
                vim.fn.stdpath('config') .. '/snippets',
                vim.fn.stdpath('data') .. '/lazy/vs-snippets',
              },
            },
          },
          copilot = {
            name = "copilot",
            module = "blink-cmp-copilot",
            score_offset = 100,
            async = true,
          },
        },
      },

      completion = {
        accept = { auto_brackets = { enabled = true } },
        menu = { draw = { treesitter = { 'lua', 'markdown' } } },
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
        ghost_text = { enabled = false },
        list = {
          selection = {
            preselect = function(ctx) return ctx.mode ~= 'cmdline' end,
            auto_insert = true,
          }
        },
      },

      signature = { enabled = true }
    })
  end
}
