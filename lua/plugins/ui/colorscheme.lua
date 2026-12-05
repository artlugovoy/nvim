return {
  "sainnhe/gruvbox-material",
  lazy = false,
  priority = 1000,
  config = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("CustomHighlights", { clear = true }),
      callback = function()
        vim.api.nvim_set_hl(0, "SnacksIndent", { fg = "#7c7c7c" })
      end,
    })
    vim.cmd([[colorscheme gruvbox-material]])
  end,
}
