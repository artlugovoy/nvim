return {
  "CopilotC-Nvim/CopilotChat.nvim",
  dependencies = {
    'zbirenbaum/copilot.lua',
    'nvim-lua/plenary.nvim'
  },
  cmd = {
    "CopilotChat",
    "CopilotChatOpen",
    "CopilotChatToggle",
    "CopilotChatModels",
  },
  keys = {
    { '<leader>cp', '<cmd>CopilotChatToggle<cr>', mode = { 'n', 'v' }, desc = "Toggle CopilotChat" },
  },
  opts = function()
    local copilot = require('CopilotChat.config.providers').copilot

    return {
      mappings = {
        submit_prompt = { normal = '<Leader>s', insert = '<C-s>' },
      },
      providers = {
        bonsai = {
          get_headers = function() return {} end,
          get_models = function()
            return {
              {
                id = 'bonsai',
                name = 'Bonsai 2.5 27B (local)',
                max_input_tokens = 90000,
                max_output_tokens = 16384,
                streaming = true,
                tools = true,
              },
            }
          end,
          prepare_input = copilot.prepare_input,
          prepare_output = copilot.prepare_output,
          get_url = function() return 'http://127.0.0.1:8080/v1/chat/completions' end,
        },
      },
    }
  end,
}
