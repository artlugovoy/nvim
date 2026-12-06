# Keymaps

The leader key is `,`. Press `,` and wait to see the next keys in which-key, or `,?` for the
current buffer's mappings. Mappings live in `lua/core/keymaps.lua` and in the `keys` of each plugin
spec under `lua/plugins/`.

Modes: **n** normal, **x** visual, **i** insert.

## Start screen

Single keys on the dashboard shown when Neovim starts without a file.

| Key | Action |
| --- | --- |
| `f` / `g` / `r` | Find file / find text / recent files |
| `n` | New file |
| `e` | File explorer |
| `G` | lazygit |
| `a` | CopilotChat with the local Bonsai model selected |
| `c` | Find a file in the Neovim config |
| `L` / `M` | Lazy / Mason |
| `q` | Quit |
| `1`–`6` | Open a recent file |
| `7`–`9`, `0`, `b` | Open a recent project |

## Files, buffers and windows

| Key | Mode | Action | Defined in |
| --- | --- | --- | --- |
| `,w` | n | Save | core/keymaps |
| `,q` | n | Save all and quit | core/keymaps |
| `,sq` | n | Close window | core/keymaps |
| `,<Esc>` | n | Quit without saving | core/keymaps |
| `,e` | n | Edit a file in the current file's folder (prompt) | core/keymaps |
| `,ve` | n | Edit `init.lua` in a vertical split | core/keymaps |
| `,ss` | n | Source the current file | core/keymaps |
| `,,` | n | Alternate buffer | core/keymaps |
| `,d` | n | Delete buffer, keep the window layout | snacks |
| `,D` | n | Delete all buffers | snacks |
| `,ll` | n | Vertical split | core/keymaps |
| `,vv` | n | Next split | core/keymaps |
| `,sh` `,sj` `,sk` `,sl` | n | Move to split left / below / above / right | core/keymaps |
| `,nt` | n | Toggle file explorer | snacks |
| `,nf` | n | Reveal current file in explorer | snacks |
| `,u` | n | Toggle undo tree (built-in `nvim.undotree`) | core/keymaps |

## Search

| Key | Mode | Action | Defined in |
| --- | --- | --- | --- |
| `,f` | n | Find files | telescope |
| `,gg` | n | Live grep | telescope |
| `,bb` | n | Buffers | telescope |
| `,a` | n | Search and replace across the project | grug-far |
| `,a` | x | Search and replace the selection | grug-far |
| `,A` | n | Search and replace the word under the cursor | grug-far |
| `,<space>` | n | Clear search highlight | core/keymaps |
| `]r` / `[r` | n | Next / previous use of the symbol under the cursor | snacks |

Inside Telescope, `<C-j>` / `<C-k>` move the selection.

## Editing

| Key | Mode | Action | Defined in |
| --- | --- | --- | --- |
| `jk` | i | Escape | core/keymaps |
| `,cc` | n, x | Toggle line comment (built-in `gc`) | core/keymaps |
| `,F` | n, x | Format file or selection with the LSP | core/keymaps |
| `J` | n | Join lines, keep the cursor in place | core/keymaps |
| `,y` | n, x | Yank to system clipboard | core/keymaps |
| `,Y` | n | Yank to end of line to system clipboard | core/keymaps |
| `,p` / `,P` | n, x | Paste from system clipboard after / before | core/keymaps |

`,F` uses ruby-lsp for Ruby, which formats with rubocop only when rubocop is in the project's
Gemfile.

## Completion (blink.cmp, insert mode)

| Key | Action |
| --- | --- |
| `<Tab>` | Next item, else jump to next snippet field, else open the menu after a word |
| `<S-Tab>` | Previous item, else jump to previous snippet field |
| `<C-j>` / `<C-k>` | Next / previous item |
| `<CR>` | Accept |
| `<C-y>` | Ask the local Bonsai model for completions (see [local-ai.md](local-ai.md)) |
| `<C-Space>` | Show menu / toggle documentation |
| `<C-e>` | Hide menu |
| `<C-b>` / `<C-f>` | Scroll documentation |

## AI chat (CopilotChat)

| Key | Mode | Action |
| --- | --- | --- |
| `,cp` | n, x | Toggle the chat; in visual mode the selection is sent as context |

Inside the chat window:

| Key | Action |
| --- | --- |
| `,s` (n) / `<C-s>` (i) | Submit prompt |
| `<Tab>` (i) | Complete `#`, `@` and `/` items |
| `q` / `<C-c>` (i) | Close |
| `<C-l>` | Reset the chat |
| `<C-y>` | Accept the suggested change into the file |
| `gd` | Show diff |
| `gj` | Jump to the diff's location |
| `gy` | Yank the diff |
| `gqd` / `gqa` | Send diffs / answers to quickfix |
| `gc` | Show info (model, context) |
| `gh` | Show help |

## Git

| Key | Mode | Action | Defined in |
| --- | --- | --- | --- |
| `]h` / `[h` | n | Next / previous hunk | gitsigns |
| `,hs` | n, x | Stage hunk / selected lines | gitsigns |
| `,hr` | n, x | Reset hunk / selected lines | gitsigns |
| `,hp` | n | Preview hunk | gitsigns |
| `,hb` | n | Full blame for the current line | gitsigns |
| `,gd` | n | Diffview of all changes and merge conflicts | diffview |
| `,gh` | n | History of the current file | diffview |
| `,gH` | n | History of the branch | diffview |
| `,gq` | n | Close diffview | diffview |
| `,gb` | n | `Git blame` | fugitive |
| `,gm` | n | `Git mergetool` | fugitive |
| `,gl` | n | `Git log` into quickfix | fugitive |
| `,go` | n, x | Open file / selected lines on GitHub | snacks |
| `,lg` | n | lazygit in a floating window | snacks |

gitsigns keys exist only in buffers of files inside a git repository.

## Tests (neotest + rspec)

| Key | Action |
| --- | --- |
| `,rn` | Run the nearest test |
| `,rf` | Run the current file |
| `,ra` | Attach to the running test |
| `,rs` | Toggle summary |
| `,ro` | Toggle output panel |

Tests run with `bundle exec rspec`.

## Toggles

| Key | Action |
| --- | --- |
| `,tt` | Diagnostic virtual text |
| `,ti` | Indent guides (off at startup) |
| `,tb` | Inline git blame for the current line |
| `<F6>` | Relative line numbers |
| `,?` | Show the current buffer's mappings |

## Built into Neovim

These need no configuration. The LSP ones work whenever a language server is attached.

| Key | Action |
| --- | --- |
| `K` | Hover documentation |
| `grn` | Rename symbol |
| `gra` | Code action |
| `grr` | References |
| `gri` | Implementation |
| `grt` | Type definition |
| `gO` | Document symbols |
| `[d` / `]d` | Previous / next diagnostic |
| `<C-s>` (i) | Signature help |
| `gc` / `gcc` | Comment operator / line |
| `<C-l>` | Redraw and clear search highlight |
