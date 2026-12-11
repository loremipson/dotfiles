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

- Neovim 0.13+
- A [Nerd Font](https://www.nerdfonts.com/) for icons
- `git` in `$PATH` (for diffbandit.nvim diff review)

## Layout

- `init.lua` loads `lua/config/` (options, keymaps, autocmds, statusline), then `lua/plugins/`.
- Each file in `lua/plugins/` is named for what it does (`finder.lua`, `formatting.lua`, `git.lua`, ...) and installs its own plugins with the built-in `vim.pack`.
- LSP server defaults come from nvim-lspconfig. Overrides live in `after/lsp/<server>.lua`, and `lsp/tsc_native.lua` defines the TypeScript 7 server.

## Features

- Space as `<leader>`
- TypeScript, React, Node, Lua, Astro, Vue, Svelte, TailwindCSS
- Plugins via the built-in `vim.pack` (`:packupdate` to update)
- LSP via nvim-lspconfig + Mason (mason-tool-installer installs servers and formatters)
- Messages and cmdline via the built-in ui2
- Autocompletion via mini.completion and native LSP snippets
- AI support via OpenCode (chat/agent)
- Formatting via Conform: the first available of oxfmt, prettierd, Prettier, plus Stylua, ruff, gofumpt
- Linting via LSP: oxlint, biome, or eslint, each starting only when the project has its config
- File and grep search via fff.nvim
- Every other picker (buffers, help, LSP, diagnostics, git log) via mini.pick + mini.extra
- Git change signs and statusline branch/diff counts via mini.diff + mini.git
- Multi-file diff review and a commit panel via diffbandit.nvim
- Review comments and clipboard export via remark.nvim
- Rex pane navigation via rex-navigator.nvim
- Vim motion habit training via hardtime.nvim
- Diagnostics via tiny-inline-diagnostic.nvim
- Code actions via tiny-code-action.nvim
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
  - indentscope (current scope guide)
  - hipatterns (TODO/FIXME highlights)
- Theme picker with live preview (`<leader>cs`)
- Mini Files explorer (`-`)
- Rust + Dioxus support via rustaceanvim, rustfmt, and dxfmt
- Python support via pyright and ruff
- Go support via gopls and staticcheck

## Themes

Five theme packages are included, switchable at any time via `<leader>cs`:

| Package                                                              | Variants                                                        |
| -------------------------------------------------------------------- | --------------------------------------------------------------- |
| [Base46](https://github.com/NvChad/base46)                           | All nvchad base46 themes                                        |
| [Kanso](https://github.com/webhooked/kanso.nvim)                     | `kanso-ink`, `kanso-zen`, `kanso`                               |
| [Black Metal](https://github.com/metalelf0/black-metal-theme-neovim) | 16 bands × default + alt (32 total)                             |
| [Neomodern](https://github.com/casedami/neomodern.nvim)              | `moon`, `iceclimber`, `gyokuro`, `hojicha`, `roseprime`         |
| [Monokai Pro](https://github.com/loctvl842/monokai-pro.nvim)         | `pro`, `classic`, `machine`, `octagon`, `ristretto`, `spectrum` |

The picker previews each theme on your current buffer as you move through the list with `<C-n>`/`<C-p>` or the arrow keys. Your selection persists across restarts (saved to `~/.local/share/nvim/colorscheme.txt`). Press `<leader>tB` to toggle light/dark mode for themes that support it (Neomodern, Black Metal).

## Keymaps

### General

| Key          | Action           |
| ------------ | ---------------- |
| `jj`         | Exit insert mode |
| `<leader>cs` | Theme picker     |

### Files & Search (fff + mini.pick)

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
| `<leader>fw` | Grep word or selection  |
| `<leader>fy` | Registers               |
| `<leader>f/` | Search history          |
| `<leader>f:` | Command history         |

### Git

| Key          | Action              |
| ------------ | ------------------- |
| `<leader>gd` | Diff (uncommitted)  |
| `<leader>gD` | Diff (vs main)      |
| `<leader>gp` | Commit panel        |
| `<leader>gi` | Toggle inline diff  |

Inside a diff, `<leader>gs` stages or unstages a hunk, `]c`/`[c` jump between
hunks, `]f`/`[f` between files, `C` opens the commit panel, `g?` shows help, and
`q` closes. Hunk staging avoids `<Space>` so leader shortcuts still work.
In the commit panel, `<Space>` stages a file, `cc` writes the commit message,
and `t` toggles list/tree view.

### Review comments

| Key          | Action                               |
| ------------ | ------------------------------------ |
| `<leader>gc` | Comment on the line or visual selection |
| `<leader>gf` | Comment on the whole file            |
| `<leader>gy` | Copy the review to the clipboard     |

The right side of a diff is the real file, so you can comment on it directly.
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
| `<leader>tb` | Inline git blame      |
| `<leader>tH` | Hardtime              |
| `<leader>tg` | Indent scope          |
| `<leader>tc` | Conceal level         |
