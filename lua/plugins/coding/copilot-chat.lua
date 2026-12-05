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
  opts = {
    mappings = {
      submit_prompt = { normal = '<Leader>s', insert = '<C-s>' },
    },
  },
}
