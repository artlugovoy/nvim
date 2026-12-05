local map = vim.keymap.set

map("i", "jk", "<Esc>")

-- Save and exit
map("n", "<leader>q", "<cmd>wqa!<cr>", { desc = "Save all and quit" })
map("n", "<leader>sq", "<cmd>q<cr>", { desc = "Close window" })
map("n", "<leader>w", "<cmd>w!<cr>", { desc = "Save" })
map("n", "<leader><Esc>", "<cmd>q!<cr>", { desc = "Quit without saving" })

-- Splits
map("n", "<leader>vv", "<C-w><C-w>", { desc = "Next split" })
map("n", "<leader>sh", "<C-w>h", { desc = "Split left" })
map("n", "<leader>sj", "<C-w>j", { desc = "Split below" })
map("n", "<leader>sk", "<C-w>k", { desc = "Split above" })
map("n", "<leader>sl", "<C-w>l", { desc = "Split right" })
map("n", "<leader>ll", "<cmd>vsplit<cr>", { desc = "Vertical split" })

map("n", "<leader><leader>", "<C-^>", { desc = "Alternate buffer" })

-- Config
map("n", "<leader>ve", "<cmd>vsplit $MYVIMRC<cr>", { desc = "Edit init.lua" })
map("n", "<leader>ss", "<cmd>source<cr>", { desc = "Source current file" })

map("n", "<leader>e", ":edit <C-R>=expand('%:h').'/'<CR>", { desc = "Edit file in current dir" })

map("n", "<F6>", "<cmd>set relativenumber!<cr>", { desc = "Toggle relative numbers" })

map("n", "<leader><space>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- System clipboard
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
map("n", "<leader>Y", '"+yg_', { desc = "Yank to end of line to clipboard" })
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from clipboard" })
map({ "n", "v" }, "<leader>P", '"+P', { desc = "Paste from clipboard before" })

map("n", "J", "mzJ`z", { desc = "Join lines, keep cursor" })

map("n", "<leader>tt", function()
  local enabled = vim.diagnostic.config().virtual_text
  vim.diagnostic.config({ virtual_text = not enabled })
end, { desc = "Toggle diagnostic virtual text" })

-- Comments (built-in gc)
map("n", "<leader>cc", "gcc", { remap = true, desc = "Toggle line comment" })
map("x", "<leader>cc", "gc", { remap = true, desc = "Toggle line comment" })

-- Undo tree (built-in, loaded on first use)
map("n", "<leader>u", function()
  vim.cmd.packadd("nvim.undotree")
  require("undotree").open()
end, { desc = "Toggle UndoTree" })

map({ "n", "x" }, "<leader>F", function() vim.lsp.buf.format({ async = true }) end, { desc = "Format (LSP)" })
