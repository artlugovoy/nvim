return {
  'neovim/nvim-lspconfig',
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    'mason-org/mason.nvim',
    'mason-org/mason-lspconfig.nvim',
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      -- ruby_lsp already runs rubocop through the project bundle
      automatic_enable = { exclude = { "rubocop" } },
    })

    -- Add custom LSP server configs here if needed
    -- Example:
    -- local lspconfig = require('lspconfig')
    -- lspconfig.lua_ls.setup({})
  end
}
