return {
  'milanglacier/minuet-ai.nvim',
  dependencies = { 'nvim-lua/plenary.nvim' },
  lazy = true,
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
