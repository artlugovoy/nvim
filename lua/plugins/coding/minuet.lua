return {
  'milanglacier/minuet-ai.nvim',
  dependencies = { 'nvim-lua/plenary.nvim' },
  lazy = true,
  config = function(_, opts)
    require('minuet').setup(opts)

    -- minuet drops suggestions that only repeat the code after the cursor, which looks like a no-op
    vim.api.nvim_create_autocmd('User', {
      pattern = 'MinuetRequestFinished',
      group = vim.api.nvim_create_augroup('MinuetEmptyNotice', { clear = true }),
      callback = function()
        vim.defer_fn(function()
          local items = require('blink.cmp').get_items() or {}
          local found = vim.iter(items):any(function(item) return item.source_id == 'minuet' end)
          if not found and vim.fn.mode() == 'i' then
            vim.notify('Bonsai: nothing new to suggest', vim.log.levels.INFO)
          end
        end, 300)
      end,
    })
  end,
  opts = {
    provider = 'openai_compatible',
    n_completions = 1,
    context_window = 8000,
    request_timeout = 5,
    provider_options = {
      openai_compatible = {
        name = 'Bonsai',
        end_point = 'http://127.0.0.1:8080/v1/chat/completions',
        -- llama-server needs no key; minuet only requires the named env var to be non-empty
        api_key = 'TERM',
        model = 'bonsai',
        stream = true,
        optional = {
          max_tokens = 256,
          chat_template_kwargs = { enable_thinking = false },
        },
      },
    },
  },
}
