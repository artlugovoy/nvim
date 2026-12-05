return {
  'dlyongemallo/diffview-plus.nvim',
  version = '*',
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggle", "DiffviewFileHistory" },
  keys = {
    { '<leader>gd', '<cmd>DiffviewOpen<cr>', desc = "Diffview: changes / conflicts" },
    { '<leader>gh', '<cmd>DiffviewFileHistory %<cr>', desc = "Diffview: file history" },
    { '<leader>gH', '<cmd>DiffviewFileHistory<cr>', desc = "Diffview: branch history" },
    { '<leader>gq', '<cmd>DiffviewClose<cr>', desc = "Diffview: close" },
  },
  opts = {},
}
