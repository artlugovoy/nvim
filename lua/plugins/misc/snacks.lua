return {
  'folke/snacks.nvim',
  lazy = false,
  priority = 1000,
  opts = {
    dashboard = {
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { icon = " ", title = "Recent Files", section = "recent_files", cwd = true, indent = 2, padding = 1 },
        { section = "startup" },
      },
    },
    input = {},
    bufdelete = {},
    indent = { enabled = false },
    words = {},
    gitbrowse = {},
    lazygit = {},
    explorer = {},
  },
  keys = {
    { '<leader>d', function() Snacks.bufdelete() end, desc = "Delete buffer" },
    { '<leader>D', function() Snacks.bufdelete.all() end, desc = "Delete all buffers" },
    { '<leader>nt', function() Snacks.explorer() end, desc = "Toggle explorer" },
    { '<leader>nf', function() Snacks.explorer.reveal() end, desc = "Reveal file in explorer" },
    {
      '<leader>ti',
      function()
        if Snacks.indent.enabled then Snacks.indent.disable() else Snacks.indent.enable() end
      end,
      desc = "Toggle indent guides",
    },
    { '<leader>go', function() Snacks.gitbrowse() end, mode = { 'n', 'v' }, desc = "Open in browser" },
    { '<leader>lg', function() Snacks.lazygit() end, desc = "Lazygit" },
    { ']r', function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference" },
    { '[r', function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev reference" },
  },
}
