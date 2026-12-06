# Plugins

Managed by [lazy.nvim](https://github.com/folke/lazy.nvim). Each plugin has its own file under
`lua/plugins/<category>/`. Versions are pinned in `lazy-lock.json`.

## Coding

| Plugin | File | Purpose |
| --- | --- | --- |
| [blink.cmp](https://github.com/saghen/blink.cmp) | `coding/cmp.lua` | Completion menu. Sources: LSP, path, snippets, buffer and, on `<C-y>`, the local AI. Snippets use Neovim's `vim.snippet`. |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | `coding/cmp.lua` | Snippet collection, loaded by blink automatically. |
| [vs-snippets](https://github.com/kitagry/vs-snippets) | `coding/cmp.lua` | Extra snippets (Go, Ruby, ERB, Rust and more) in VSCode format, added to blink's `search_paths`. |
| [minuet-ai.nvim](https://github.com/milanglacier/minuet-ai.nvim) | `coding/minuet.lua` | AI completion from the local Bonsai model. See [local-ai.md](local-ai.md). |
| [CopilotChat.nvim](https://github.com/CopilotC-Nvim/CopilotChat.nvim) | `coding/copilot-chat.lua` | Chat window with GitHub Copilot models plus a local `bonsai` provider. |
| [copilot.lua](https://github.com/zbirenbaum/copilot.lua) | `coding/copilot.lua` | Copilot authentication for CopilotChat. Suggestions and panel are off; loads only with the chat. |

## Editor

| Plugin | File | Purpose |
| --- | --- | --- |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | `editor/telescope.lua` | Find files, live grep, buffers. |
| [telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim) | `editor/telescope.lua` | Telescope as `vim.ui.select` (code actions and similar). Telescope loads on the first selection. |
| [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) | `editor/grug-far.lua` | Project-wide search and replace with live preview (ripgrep). |
| [vim-matchup](https://github.com/andymass/vim-matchup) | `editor/matchup.lua` | Better `%` matching; shows off-screen matches in a popup. |

## Git

| Plugin | File | Purpose |
| --- | --- | --- |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | `git/gitsigns.lua` | Changed lines in the sign column; stage, reset, preview and blame hunks. |
| [diffview-plus.nvim](https://github.com/dlyongemallo/diffview-plus.nvim) | `git/diffview.lua` | Diff of all changes, 3-way merge view for conflicts, file and branch history. Maintained fork of [diffview.nvim](https://github.com/sindrets/diffview.nvim). |
| [vim-fugitive](https://github.com/tpope/vim-fugitive) | `git/fugitive.lua` | `:Git` commands: blame, mergetool, log. |

## LSP and syntax

| Plugin | File | Purpose |
| --- | --- | --- |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | `lsp/lspconfig.lua` | Server configurations used by `vim.lsp.enable`. |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | `lsp/lspconfig.lua` | Installs language servers (`:Mason`). |
| [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) | `lsp/lspconfig.lua` | Enables every server Mason installed, except `rubocop` (ruby-lsp already runs it). |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | `lsp/treesitter.lua` | `main` branch. Installs parsers and starts highlighting on every `FileType`. Not lazy-loaded by design. |
| [nvim-lsp-endhints](https://github.com/chrisgrieser/nvim-lsp-endhints) | `lsp/endhints.lua` | Shows inlay hints at the end of the line. |

Language servers installed through Mason: `ruby-lsp`, `lua-language-server`, `rust-analyzer`,
`rubocop` (binary kept, server not auto-enabled).

## UI

| Plugin | File | Purpose |
| --- | --- | --- |
| [gruvbox-material](https://github.com/sainnhe/gruvbox-material) | `ui/colorscheme.lua` | Colorscheme. Also sets the indent guide color (`SnacksIndent`, `#7c7c7c`). |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | `ui/lualine.lua` | Global statusline; shows a "Bonsai" spinner while the local AI works. |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | `ui/which-key.lua` | Popup with the next possible keys and leader group names. |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | `ui/devicons.lua` | File icons. |

## Misc

| Plugin | File | Purpose |
| --- | --- | --- |
| [snacks.nvim](https://github.com/folke/snacks.nvim) | `misc/snacks.lua` | Collection of small modules, see below. |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) | `misc/render-markdown.lua` | Renders markdown in the buffer. Off by default (`:RenderMarkdown toggle`). |
| [markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim) | `misc/markdown-preview.lua` | Live markdown preview in the browser (`:MarkdownPreview`). |

snacks.nvim modules in use:

| Module | Purpose |
| --- | --- |
| [dashboard](https://github.com/folke/snacks.nvim/blob/main/docs/dashboard.md) | Start screen: shortcuts on the left; recent files in this folder, projects and git status on the right (stacked in narrow windows) |
| [input](https://github.com/folke/snacks.nvim/blob/main/docs/input.md) | Nicer `vim.ui.input` (rename prompts and similar) |
| [explorer](https://github.com/folke/snacks.nvim/blob/main/docs/explorer.md) | File tree with git status and diagnostics |
| [bufdelete](https://github.com/folke/snacks.nvim/blob/main/docs/bufdelete.md) | Delete buffers without closing windows |
| [indent](https://github.com/folke/snacks.nvim/blob/main/docs/indent.md) | Indent guides and current scope; off at startup, `,ti` toggles |
| [words](https://github.com/folke/snacks.nvim/blob/main/docs/words.md) | Highlights other uses of the symbol under the cursor |
| [gitbrowse](https://github.com/folke/snacks.nvim/blob/main/docs/gitbrowse.md) | Opens the file or selection on GitHub |
| [lazygit](https://github.com/folke/snacks.nvim/blob/main/docs/lazygit.md) | lazygit in a floating window |

The snacks picker is not enabled; Telescope stays the picker.

## Tests

| Plugin | File | Purpose |
| --- | --- | --- |
| [neotest](https://github.com/nvim-neotest/neotest) | `test/neotest.lua` | Test runner UI. |
| [neotest-rspec](https://github.com/olimorris/neotest-rspec) | `test/neotest.lua` | RSpec adapter, runs `bundle exec rspec`. |
| [nvim-nio](https://github.com/nvim-neotest/nvim-nio), [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | | Libraries neotest and others depend on. |

## Built into Neovim instead of a plugin

| Feature | Replaces | Notes |
| --- | --- | --- |
| `gc` / `gcc` commenting | Comment.nvim | `,cc` maps to it. No block comments. |
| `nvim.undotree` | undotree | Loaded on first `,u`. |
| `vim.snippet` | vim-vsnip | Used by blink.cmp. |
| LSP default keymaps | custom `on_attach` maps | `grn`, `gra`, `grr`, `gri`, `grt`, `gO`, `K`. |
