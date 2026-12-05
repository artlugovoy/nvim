return {
  'MagicDuck/grug-far.nvim',
  cmd = "GrugFar",
  keys = {
    { '<leader>a', function() require('grug-far').open() end, desc = "Search and replace" },
    { '<leader>a', function() require('grug-far').with_visual_selection() end, mode = 'x', desc = "Search selection" },
    { '<leader>A', function() require('grug-far').open({ prefills = { search = vim.fn.expand('<cword>') } }) end, desc = "Search word under cursor" },
  },
  opts = {},
}
