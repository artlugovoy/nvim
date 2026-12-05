# nvim configuration

Personal Neovim setup for Ruby, Go and Lua work, built on [lazy.nvim](https://github.com/folke/lazy.nvim).
The leader key is `,`.

- [Keymaps](docs/keymaps.md): every mapping, grouped by task
- [Plugins](docs/plugins.md): what each plugin does and why it is here
- [Local AI](docs/local-ai.md): autocomplete and chat with a local Bonsai model

## Requirements

- Neovim 0.12+ (uses the built-in undotree, `vim.lsp.enable` and LSP default keymaps)
- `git`, `curl`, `tar`, a C compiler and the `tree-sitter` CLI 0.26.1+ (treesitter parsers are
  compiled locally; install the CLI from your package manager, not npm)
- [ripgrep](https://github.com/BurntSushi/ripgrep) for Telescope live grep and grug-far
- A [Nerd Font](https://www.nerdfonts.com/) in the terminal
- Optional: [lazygit](https://github.com/jesseduffield/lazygit) for `,lg`
- Optional: Ruby (via rbenv) for `ruby-lsp`, which Mason installs as a gem
- Optional: a llama-server on `127.0.0.1:8080` for the local AI features

## Install

```sh
git clone git@github.com:artlugovoy/nvim.git ~/.config/nvim
nvim
```

lazy.nvim bootstraps itself on first start and installs every plugin. Treesitter parsers and
language servers (through Mason) are installed on first use. Plugin versions are pinned in
`lazy-lock.json`; `:Lazy restore` brings plugins back to those versions.

## Layout

```
init.lua                  loads core/ then lazy.nvim
lua/core/
  options.lua             editor options
  keymaps.lua             mappings that don't belong to a plugin
  autocmds.lua            :LazyCleanPlugins command
  lazy.lua                lazy.nvim bootstrap and setup
lua/plugins/              one file per plugin, imported by category
  coding/                 completion (blink.cmp), local AI (minuet), CopilotChat
  editor/                 telescope, grug-far, matchup
  git/                    gitsigns, diffview, fugitive
  lsp/                    lspconfig + mason, treesitter, inlay hints
  misc/                   snacks.nvim, markdown rendering and preview
  test/                   neotest with rspec
  ui/                     colorscheme, lualine, which-key, icons
lua/utils/                small helpers shared by plugin configs
docs/                     reference documentation
```

Each file under `lua/plugins/` returns a lazy.nvim spec, including its own keys. To add a plugin,
create a file in the matching category folder.

## Most used keys

| Key | Action |
| --- | --- |
| `,f` / `,gg` / `,bb` | Find files / live grep / buffers |
| `,a` | Search and replace across the project |
| `,nt` | File explorer |
| `,cc` | Toggle comment |
| `,F` | Format with the LSP |
| `<C-y>` (insert) | Ask the local AI for completions |
| `,cp` | Toggle CopilotChat |
| `]h` `[h` / `,hp` | Next/previous git hunk / preview hunk |
| `,gd` | Diffview of changes and conflicts |
| `,rn` / `,rf` | Run nearest test / test file |

Press `,` and wait for which-key to list everything, or see [docs/keymaps.md](docs/keymaps.md).

## Maintenance

- `:Lazy` shows plugin status; `:Lazy sync` installs, cleans and updates everything
- `:Mason` manages language servers
- `:checkhealth` reports missing tools
- `:LazyCleanPlugins` resets local changes inside plugin checkouts before an update
