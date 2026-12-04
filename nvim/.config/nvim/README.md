<img width="1512" height="945" alt="SCR-20260321-kjet-2" src="https://github.com/user-attachments/assets/f536affb-6215-4b08-adee-560289d5aa92" />

A minimal, efficient, opinionated Neovim configuration targeting frontend development.

<details>
<summary>More screenshots</summary>

### Tailwind value rendering

  <img width="3024" height="1891" alt="SCR-20260321-klhp-2" src="https://github.com/user-attachments/assets/a403c9db-0e7d-49bf-ada7-1b3f12b9f743" />

### Completion

  <img width="1512" height="328" alt="SCR-20260321-klxi" src="https://github.com/user-attachments/assets/827d862b-c86a-49e8-94fa-d0db04cf022f" />

### Colorscheme picker

  <img width="1219" height="756" alt="SCR-20260321-kqal-2" src="https://github.com/user-attachments/assets/34f129cc-986c-4f0d-94cd-99b47070a910" />

</details>

## Install

```sh
git clone git@github.com:loremipson/nvim.git ~/.config
```

### Prerequisites

- Neovim 0.12+
- A [Nerd Font](https://www.nerdfonts.com/) for icons
- `node` in `$PATH` (for TypeScript scratch buffer runner)
- `git` in `$PATH` (for zdiff.nvim diff review)

## Features

- Space as `<leader>`
- TypeScript, React, Node, Lua, Astro, Vue, TailwindCSS
- Lazy plugin loading via lazy.nvim
- LSP via native lsp + Mason (auto-installs servers)
- Autocompletion via mini.completion and native LSP snippets
- AI support via OpenCode (chat/agent)
- Formatting via Conform — Auto supports oxfmt -> Prettier -> Stylua
- Linting via lsp — Auto supports oxlint -> biome -> eslint
- Git signs
- Multi-file diff review via zdiff.nvim
- Review comments and clipboard export via remark.nvim
- Rex pane navigation via rex-navigator.nvim
- Vim motion habit training via hardtime.nvim
- Diagnostics via tiny-inline-diagnostic.nvim, with Snacks picker overviews
- Code actions via tiny-code-action.nvim with Snacks picker integration
- TypeScript error translation via ts-error-translator
- TailwindCSS value inspection via tw-values
- Editing helpers via mini.nvim
  - ai (textobjects)
  - pairs (auto-pairs)
  - jump (enhanced f/t motions)
  - icons (devicon provider)
  - surround (surround motions, using nvim-surround shortcuts)
  - clue (keybinding hints)
  - files (file explorer and filesystem editing)
- Native search highlighting with statusline counts
- Snacks.nvim
  - picker
  - notifier
  - input
  - indent guides
  - scroll
  - statuscolumn
  - scratch buffers
  - words
  - toggles
- Theme picker with live preview (`<leader>cs`)
- Mini Files explorer (`-`)
- Rust + Dioxus support via rustacean, rustfmt, and dxfmt
- Python support via pyright, and ruff
- Go support via gopls, and staticcheck

## Themes

Five theme packages are included, switchable at any time via `<leader>cs`:

| Package                                                              | Variants                                                        |
| -------------------------------------------------------------------- | --------------------------------------------------------------- |
| [Base46](https://github.com/NvChad/base46)                           | All nvchad base46 themes                                        |
| [Kanso](https://github.com/webhooked/kanso.nvim)                     | `kanso-ink`, `kanso-zen`, `kanso`                               |
| [Black Metal](https://github.com/metalelf0/black-metal-theme-neovim) | 16 bands × default + alt (32 total)                             |
| [Neomodern](https://github.com/casedami/neomodern.nvim)              | `moon`, `iceclimber`, `gyokuro`, `hojicha`, `roseprime`         |
| [Monokai Pro](https://github.com/loctvl842/monokai-pro.nvim)         | `pro`, `classic`, `machine`, `octagon`, `ristretto`, `spectrum` |

The picker live-previews each theme against your current buffer as you browse. Your selection persists across restarts (saved to `~/.local/share/nvim/colorscheme.txt`). Press `<leader>tB` to toggle light/dark mode for themes that support it (Neomodern, Black Metal).

## Keymaps

### General

| Key          | Action           |
| ------------ | ---------------- |
| `jj`         | Exit insert mode |
| `<leader>cs` | Theme picker     |

### Files & Search (Snacks picker)

| Key          | Action                  |
| ------------ | ----------------------- |
| `<leader>ff` | Find files              |
| `<leader>fg` | Live grep               |
| `<leader>fb` | Buffers                 |
| `<leader>fh` | Help tags               |
| `<leader>fr` | Resume last picker      |
| `<leader>fs` | LSP symbols (buffer)    |
| `<leader>fS` | LSP symbols (workspace) |
| `<leader>fc` | Git log                 |
| `<leader>fw` | Grep word under cursor  |
| `<leader>fy` | Registers               |
| `<leader>f/` | Search history          |
| `<leader>f:` | Command history         |

### Git

| Key          | Action              |
| ------------ | ------------------- |
| `<leader>zd` | Zdiff (uncommitted) |
| `<leader>zD` | Zdiff (vs main)     |

Inside zdiff, use `<Tab>` to expand or collapse a file, `<CR>` to open its
source, `R` to refresh, and `q` to close the diff. The diff buffer is non-editable.

### Review comments

| Key          | Action                               |
| ------------ | ------------------------------------ |
| `<leader>zc` | Comment on the line or visual selection |
| `<leader>zf` | Comment on the whole file            |
| `<leader>zy` | Copy the review to the clipboard     |

In zdiff, press `<CR>` to jump to the source before commenting.
Use `:RemarkView` to preview the review, `:RemarkComments` to jump to a comment,
and `:RemarkClear` to clear comments. `:RemarkExport github` copies a GitHub CLI
command for creating a pending PR review without running it.

### Toggles

| Key          | Action                |
| ------------ | --------------------- |
| `<leader>ts` | Spelling              |
| `<leader>tw` | Line wrap             |
| `<leader>tl` | Line numbers          |
| `<leader>tL` | Relative line numbers |
| `<leader>tD` | Diagnostics           |
| `<leader>tT` | Treesitter            |
| `<leader>tB` | Dark/light background |
| `<leader>th` | Inlay hints           |
| `<leader>tH` | Hardtime              |
| `<leader>tg` | Indent guides         |
| `<leader>tm` | Dim (focus mode)      |
| `<leader>tc` | Conceal level         |

### Scratch Buffers

| Key         | Action                |
| ----------- | --------------------- |
| `<leader>.` | Toggle scratch buffer |
| `<leader>S` | Select scratch buffer |
