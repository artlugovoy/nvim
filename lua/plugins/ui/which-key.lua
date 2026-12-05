return {
  'folke/which-key.nvim',
  event = "VeryLazy",
  opts = {
    spec = {
      { '<leader>b', group = "buffers" },
      { '<leader>c', group = "comment / chat" },
      { '<leader>g', group = "git" },
      { '<leader>h', group = "hunks" },
      { '<leader>l', group = "split / lazygit" },
      { '<leader>n', group = "explorer" },
      { '<leader>r', group = "tests" },
      { '<leader>s', group = "splits" },
      { '<leader>t', group = "toggles" },
    },
  },
  keys = {
    { '<leader>?', function() require('which-key').show({ global = false }) end, desc = "Buffer keymaps" },
  },
}
