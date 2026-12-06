return {
  'folke/snacks.nvim',
  lazy = false,
  priority = 1000,
  opts = {
    dashboard = {
      preset = {
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = "󰙅 ", key = "e", desc = "Explorer", action = function() Snacks.explorer() end },
          { icon = " ", key = "G", desc = "Lazygit", action = function() Snacks.lazygit() end },
          {
            icon = "󰚩 ",
            key = "a",
            desc = "Bonsai Chat",
            action = function() require('CopilotChat').open({ model = 'bonsai' }) end,
          },
          { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
          { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy" },
          {
            icon = " ",
            key = "M",
            desc = "Mason",
            action = function()
              require('lazy').load({ plugins = { 'nvim-lspconfig' } })
              vim.cmd('Mason')
            end,
          },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
      formats = {
        icon = function(item)
          if item.icon == "directory" then
            return { Snacks.dashboard.icon(item.file, "directory")[1], hl = "SnacksDashboardDirIcon", width = 2 }
          end
          if item.file and item.icon == "file" then
            return Snacks.dashboard.icon(item.file, "file")
          end
          return { item.icon, width = 2, hl = "icon" }
        end,
        file = function(item, ctx)
          local fname = vim.fn.fnamemodify(item.file, ":~:.")
          if ctx.width and vim.fn.strchars(fname) > ctx.width then
            fname = "…" .. vim.fn.strcharpart(fname, vim.fn.strchars(fname) - ctx.width + 1)
          end
          local dir, file = fname:match("^(.*/)(.+)$")
          return dir and { { dir, hl = "dir" }, { file, hl = "file" } } or { { fname, hl = "file" } }
        end,
      },
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
        function()
          -- Pixel squares from look.png: left half dark shade, right half light shade
          local rows = { { "▀ █", "█ ▀" }, { "██ ", " ██" }, { "▄ █", "█ ▄" } }
          local items = {}
          for r, halves in ipairs(rows) do
            local text = {}
            for i = 1, 6 do
              table.insert(text, { halves[1], hl = "SnacksDashboardSquare" .. i .. "Dark" })
              table.insert(text, { " " })
              table.insert(text, { halves[2], hl = "SnacksDashboardSquare" .. i .. "Light" })
              if i < 6 then table.insert(text, { "   " }) end
            end
            table.insert(items, { pane = 2, align = "center", text = text, padding = r == 1 and { 0, 1 } or (r == #rows and 1 or 0) })
          end
          return items
        end,
        { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", cwd = true, limit = 6, indent = 2, padding = 1 },
        { pane = 2, icon = " ", title = "Projects", section = "projects", limit = 5, indent = 2, padding = 1 },
        function()
          if not Snacks.git.get_root() then return {} end
          local lines = vim.fn.systemlist({ 'git', 'status', '--short', '--branch', '--renames' })
          if vim.v.shell_error ~= 0 then return {} end
          local items = { { pane = 2, icon = " ", title = "Git Status" } }
          local max = 6
          for i, line in ipairs(lines) do
            if i > max then
              table.insert(items, { pane = 2, text = { { ("  … %d more"):format(#lines - max), hl = "comment" } }, indent = 3 })
              break
            end
            local text
            if i == 1 then
              local branch, remote, tail = line:match("^## (.-)%.%.%.(%S+)(.*)$")
              text = { { "## ", hl = "SnacksDashboardGitText" }, { branch or line:sub(4), hl = "SnacksDashboardGitBranch" } }
              if remote then
                vim.list_extend(text, {
                  { "...", hl = "SnacksDashboardGitText" },
                  { remote, hl = "SnacksDashboardGitRemote" },
                  { tail, hl = "SnacksDashboardGitText" },
                })
              end
            else
              text = { { line:sub(1, 2), hl = "SnacksDashboardGitCode" }, { line:sub(3), hl = "SnacksDashboardGitText" } }
            end
            table.insert(items, { pane = 2, text = text, indent = 3 })
          end
          items[#items].padding = 1
          return items
        end,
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
