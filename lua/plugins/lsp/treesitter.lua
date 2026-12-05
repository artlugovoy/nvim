return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').install({
      "lua", "vim", "vimdoc", "query",
      "ruby", "go", "markdown", "markdown_inline"
    })

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('TreesitterStart', { clear = true }),
      callback = function(ev) pcall(vim.treesitter.start, ev.buf) end,
    })
  end
}
