-- Set leader key
vim.g.mapleader = ","
vim.g.maplocalleader = ","

-- General options
vim.o.timeoutlen = 400
vim.o.foldenable = false
vim.o.swapfile = false
vim.o.writebackup = false
vim.o.backup = false

-- UI configuration
vim.o.title = true
vim.o.cursorline = true
vim.o.scrolloff = 5
vim.o.smartindent = true
vim.o.wildmode = 'list:longest'
vim.o.visualbell = true
vim.o.laststatus = 3
vim.o.showmode = false
vim.o.number = true
vim.o.relativenumber = true
vim.o.undofile = true
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.termguicolors = true
vim.o.colorcolumn = '100'

-- Tabs and indentation
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.wrap = false
vim.o.textwidth = 100
vim.o.formatoptions = 'n'

vim.o.updatetime = 250

-- Theme options (if applicable to some plugins)
vim.o.background = "dark"
vim.g.gruvbox_material_palette = 'mix'
vim.g.gruvbox_material_background = 'medium'

-- Enable vim to read directory specific .vimrc (from _remaps.lua)
vim.o.exrc = true
