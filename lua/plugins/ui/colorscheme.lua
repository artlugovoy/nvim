-- Start screen colors taken from look.png (tokyonight moon palette)
local dashboard_colors = {
  SnacksDashboardHeader = { fg = "#82aaff" },
  SnacksDashboardDesc = { fg = "#86e1fc" },
  SnacksDashboardIcon = { fg = "#65bcff" },
  SnacksDashboardKey = { fg = "#ff966c" },
  SnacksDashboardTitle = { fg = "#82aaff", bold = true },
  SnacksDashboardDir = { fg = "#545c7e" },
  SnacksDashboardDirIcon = { fg = "#0db9d7" },
  SnacksDashboardFile = { fg = "#65bcff" },
  SnacksDashboardFooter = { fg = "#65bcff" },
  SnacksDashboardSpecial = { fg = "#fca7ea" },
  SnacksDashboardGitText = { fg = "#c8d3f5" },
  SnacksDashboardGitBranch = { fg = "#c3e88d" },
  SnacksDashboardGitRemote = { fg = "#ff757f" },
  SnacksDashboardGitCode = { fg = "#ff757f" },
}

-- Two shades per square, left to right: red, green, yellow, blue, purple, cyan
local square_colors = {
  { "#ff757f", "#ff8d94" },
  { "#c3e88d", "#c7fb6d" },
  { "#ffc777", "#ffd8ab" },
  { "#82aaff", "#9ab8ff" },
  { "#c099ff", "#caabff" },
  { "#86e1fc", "#b2ebff" },
}

return {
  "sainnhe/gruvbox-material",
  lazy = false,
  priority = 1000,
  config = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("CustomHighlights", { clear = true }),
      callback = function()
        vim.api.nvim_set_hl(0, "SnacksIndent", { fg = "#7c7c7c" })
        for group, spec in pairs(dashboard_colors) do
          vim.api.nvim_set_hl(0, group, spec)
        end
        for i, shades in ipairs(square_colors) do
          vim.api.nvim_set_hl(0, "SnacksDashboardSquare" .. i .. "Dark", { fg = shades[1] })
          vim.api.nvim_set_hl(0, "SnacksDashboardSquare" .. i .. "Light", { fg = shades[2] })
        end
      end,
    })
    vim.cmd([[colorscheme gruvbox-material]])
  end,
}
