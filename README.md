# Neovim Configuration

My personal Neovim configuration, written in Lua and managed with [lazy.nvim](https://github.com/folke/lazy.nvim).

## Overview

This repository contains my Neovim configuration, including editor options, keymaps, plugin specifications, and a lockfile for reproducible plugin versions.

The configuration is organized around:

- `init.lua` — entry point; sets leader keys, bootstraps `lazy.nvim`, and loads `vim-options` and `plugins`.
- `lua/vim-options.lua` — editor options, WSL clipboard integration, and general keymaps.
- `lua/plugins/` — plugin specifications loaded automatically by `lazy.nvim`.
- `lazy-lock.json` — pinned plugin revisions.
- `.luarc.json` — Lua language-server configuration.

## Requirements

- [Neovim](https://neovim.io/) (0.11+ for the native `vim.lsp.config` / `vim.lsp.enable` API)
- Git
- A working terminal environment with a Nerd Font (recommended for icons)

Language servers, formatters, and related tooling can be installed separately or via `mason.nvim`:

- **LSP servers** (`mason-lspconfig.nvim`): `lua_ls`, `pyright`, `clangd`, and `rust_analyzer` (configured in `lua/plugins/lsp-config.lua`)
- **Formatters** (`conform.nvim`): `stylua`, `ruff`, `rustfmt`, and `clang-format`

### Windows clipboard from WSL

`lua/vim-options.lua` configures `win32yank.exe` for system clipboard integration (`unnamedplus`). This is intended for a WSL environment where `win32yank.exe` is available on `PATH`.

If you use this configuration outside WSL, adjust or remove the `vim.g.clipboard` block in `lua/vim-options.lua` to match your system.

## Installation

Back up any existing Neovim configuration before replacing it:

```bash
git clone git@github.com:V33010/nvim-config.git ~/.config/nvim
```

Then start Neovim:

```bash
nvim
```

`init.lua` bootstraps `lazy.nvim` if it is not already installed and installs the configured plugins.

To synchronize plugins manually from inside Neovim:

```vim
:Lazy sync
```

## Configuration

### Editor options

`lua/vim-options.lua` configures:

- Automatic working directory changes to the active file's directory (`autochdir`)
- Smart and automatic indentation with 4-space tabs (`expandtab`, `tabstop = 4`, `softtabstop = 4`, `shiftwidth = 4`)
- System clipboard integration via `unnamedplus` and `win32yank.exe`
- Relative and absolute line numbers
- Seven lines of scroll offset (`scrolloff = 7`)
- True-color terminal support (`termguicolors`)
- Swap files disabled (`swapfile = false`)
- Persistent undo enabled in Neovim's data directory (`undofile = true`)
- ShaDa persistence disabled (`shada = ""`)

### Keymaps

The leader key is set to **Space**.

| Mode   | Key          | Action                                  |
| ------ | ------------ | --------------------------------------- |
| Normal | `<leader>q`  | Quit                                    |
| Normal | `<leader>w`  | Write and quit                          |
| Normal | `<leader>s`  | Save file                               |
| Insert | `<C-s>`      | Save file and return to Normal mode     |
| Visual | `>`          | Indent right and keep selection         |
| Visual | `<`          | Indent left and keep selection          |
| Normal | `<leader>ft` | Open an embedded terminal               |
| Normal | `<leader>sh` | Create a horizontal split               |
| Normal | `<leader>sv` | Create a vertical split                 |
| Normal | `<leader>sc` | Close the current split                 |
| Normal | `<leader>+`  | Increase split height                   |
| Normal | `<leader>-`  | Decrease split height                   |
| Normal | `<leader><`  | Decrease split width                    |
| Normal | `<leader>>`  | Increase split width                    |
| Normal | `<C-h>`      | Move to the left window                 |
| Normal | `<C-j>`      | Move to the lower window                |
| Normal | `<C-k>`      | Move to the upper window                |
| Normal | `<C-l>`      | Move to the right window                |
| Insert | `<C-l>`      | Move cursor one character right         |
| Visual | `<leader>p`  | Wrap selected text in parentheses       |

#### LSP keymaps (active when an LSP attaches)

| Mode          | Key          | Action             |
| ------------- | ------------ | ------------------ |
| Normal        | `K`          | Hover documentation|
| Normal        | `gd`         | Go to definition   |
| Normal        | `<leader>gr` | Find references    |
| Normal/Visual | `<leader>ca` | Code action        |
| Normal        | `<leader>cr` | Rename symbol      |
| Insert        | `<C-s>`      | Signature help     |

### Formatting

Formatting on save is handled by `conform.nvim` (`lua/plugins/conform.lua`) with a 5000ms timeout:

- **Lua**: `stylua` (4-space indentation)
- **Python**: `ruff` (`ruff_fix` / `ruff_organize_imports` and `ruff_format`)
- **Rust**: `rustfmt`
- **C / C++**: `clang_format` (LLVM style, 4-space indentation)

## Plugins

Plugins are managed by `lazy.nvim` and pinned in `lazy-lock.json`:

### Completion and snippets

- [blink.cmp](https://github.com/Saghen/blink.cmp)
- [colorful-menu.nvim](https://github.com/xzbdmw/colorful-menu.nvim)
- [LuaSnip](https://github.com/L3MON4D3/LuaSnip)
- [friendly-snippets](https://github.com/rafamadriz/friendly-snippets)

### LSP, formatting, and language support

- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [mason.nvim](https://github.com/mason-org/mason.nvim) (pinned to `^1.0.0` via `lua/plugins/mason-workaround.lua`)
- [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) (pinned to `^1.0.0` via `lua/plugins/mason-workaround.lua`)
- [conform.nvim](https://github.com/stevearc/conform.nvim)
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)

### Navigation and editing

- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim)
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)
- [oil.nvim](https://github.com/stevearc/oil.nvim)
- [flash.nvim](https://github.com/folke/flash.nvim)
- [autoclose.nvim](https://github.com/m4xshen/autoclose.nvim)
- [mini.nvim](https://github.com/echasnovski/mini.nvim)
- [typr](https://github.com/nvzone/typr)
- [which-key.nvim](https://github.com/folke/which-key.nvim)

### UI and appearance

- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- [codedark](https://github.com/tomasiser/vim-code-dark)
- [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
- [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)
- [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)
- [snacks.nvim](https://github.com/folke/snacks.nvim)
- [volt](https://github.com/nvzone/volt)

### Git, diagnostics, and utilities

- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [vim-fugitive](https://github.com/tpope/vim-fugitive)
- [todo-comments.nvim](https://github.com/folke/todo-comments.nvim)
- [trouble.nvim](https://github.com/folke/trouble.nvim)
- [lsp_signature.nvim](https://github.com/ray-x/lsp_signature.nvim)
- [presence.nvim](https://github.com/andweeb/presence.nvim)
- [vim-wakatime](https://github.com/wakatime/vim-wakatime)
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)
- [nui.nvim](https://github.com/MunifTanjim/nui.nvim)

`lazy-lock.json` is the source of truth for exact plugin revisions. Some files in `lua/plugins/` (such as `alpha.lua`, `auto-save.lua`, `copilot.lua`, `dressing.lua`, `grug-far.lua`, `none-ls.lua`, and `rust.lua`) currently return `{}` and are disabled.

## Updating plugins

Open Neovim and run:

```vim
:Lazy
```

Useful `lazy.nvim` commands:

| Command        | Purpose                            |
| -------------- | ---------------------------------- |
| `:Lazy`        | Open the plugin manager            |
| `:Lazy sync`   | Install, update, and clean plugins |
| `:Lazy update` | Update plugins                     |
| `:Lazy clean`  | Remove unused plugins              |
| `:checkhealth` | Check Neovim and provider health   |

After changing plugin versions, commit the updated `lazy-lock.json` so other installations can reproduce the same plugin revisions.

## Customization

- Change editor options and general keymaps in `lua/vim-options.lua`.
- Add or modify plugin specifications in `lua/plugins/`.
- Keep `lazy-lock.json` under version control.
