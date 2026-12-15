# Personal Neovim Configuration

> A modern Neovim 0.12+ configuration built on the native `vim.pack` plugin manager, native LSP, blink.cmp, and domain-based plugin organization.

## ✨ Features

[![Ask DeepWiki](https://deepwiki.com/badge.svg)](https://deepwiki.com/aescutiadev/nvim_personalconfig)

- 🚀 **Native Plugin Manager**: Neovim 0.12 `vim.pack` with `nvim-pack-lock.json` and deferred setup via `lua/config/defer.lua`
- 🎯 **Smart File Navigation**: [Snacks.nvim](https://github.com/folke/snacks.nvim) with dashboard, fuzzy finder, live grep, git pickers, terminal, notifications, and zen mode
- 🔧 **Native LSP Support**: Neovim 0.12 `vim.lsp.enable()` with per-server configs in `lsp/` and `nvim-lspconfig` as the base config/utilities source
- 🧠 **Project-Aware TypeScript LSP**: Automatically uses `tsc` (native TS 7+ LSP) for projects on TypeScript 7+, and `vtsls` for TypeScript 6 or older (or undetected versions)
- ⚡ **Completion Engine**: [blink.cmp](https://github.com/saghen/blink.cmp) with LSP, path, snippets, buffer, and custom AI sources, plus [blink.pairs](https://github.com/Saghen/blink.pairs) for pair handling
- 🌳 **Syntax Highlighting**: [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) (`main` branch) with native `vim.treesitter.start()`
- 🗂️ **File Explorer**: [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) with git status, diagnostics, preview, and file operations
- 🔍 **Search & Replace**: [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) with lazy setup and Neo-tree integration
- 🎨 **Theme**: [Tokyonight](https://github.com/folke/tokyonight.nvim) with transparent sidebars and floats
- ⚡ **Quick Navigation**: [flash.nvim](https://github.com/folke/flash.nvim) for jumping anywhere
- 📝 **Git Integration**: [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) with inline blame, hunks, and diff actions
- 🔑 **Keymap Discovery**: [which-key.nvim](https://github.com/folke/which-key.nvim) with helix preset
- 📊 **Statusline**: [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) with buffer position, diagnostics, git diff, and LSP status
- 🤖 **AI Assistant**: [CopilotChat.nvim](https://github.com/CopilotC-Nvim/CopilotChat.nvim) with [MCPHub](https://github.com/ravitemer/mcphub.nvim) integration and a custom `nan` provider (OpenAI-compatible API via `IA_API_URL` / `IA_API_KEY`)
- 🦀 **Rust Support**: [rustaceanvim](https://github.com/mrcjkb/rustaceanvim) with rust-analyzer and [crates.nvim](https://github.com/saecki/crates.nvim) for `Cargo.toml`
- 📄 **Big File Optimization**: Automatically disables expensive features for files larger than 1MB
- 🔧 **Format on Save**: Toggle with `<leader>uf` (disabled by default)
- 📁 **Project-local Config**: `exrc` support for per-project `.nvim.lua` files
- 🪟 **UI Toggles**: Snacks toggles for spell, wrap, line numbers, diagnostics, treesitter, inlay hints, conceal, indent, dim, and background
- 🧩 **Markdown Rendering**: [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) with LSP completion support
- 🏷️ **HTML/JSX Tag Automation**: [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag)
- 🎨 **Color Picker**: [oklch-color-picker.nvim](https://github.com/eero-lehtinen/oklch-color-picker.nvim) on `<leader>v`
- 📦 **Package Info**: [package-info.nvim](https://github.com/vuki656/package-info.nvim) for `package.json`
- 🧪 **TypeScript Project Check**: [tsc.nvim](https://github.com/dmmulroy/tsc.nvim) with `:TSC` commands

### 🆕 Neovim 0.12 Highlights

- **Popup menu border**: `pumborder = 'rounded'` and `pummaxwidth = 40`
- **Native completion**: `autocomplete = false`; completion is handled by blink.cmp (native `:lua vim.lsp.completion.get()` is mapped to `<C-Space>`)
- **Built-in LSP mappings**: `grt` (type definition), `grx` (run codelens), `gO` (document symbols), `Ctrl-S` (signature help in insert mode), `gra` (code action), `grn` (rename)
- **Built-in incremental selection**: `an`/`in` (expand/shrink) and `]n`/`[n` (sibling) in visual mode via Treesitter
- **Built-in `:Undotree`** and **`:DiffTool`** plugins available via `:packadd`
- **`vim.net.request()`**: Built-in HTTP client
- **`vim.diagnostic.status()`** / **`vim.lsp.status()`**: Statusline integration APIs
- **Markdown highlighting by default**: Treesitter-based, no extra setup needed
- **`ui2` enabled**: `require('vim._core.ui2').enable()` in `init.lua`

### 🔤 Supported Languages

Servers are enabled in `lua/config/lsp.lua`. A server whose binary is not found is skipped and reported once at startup.

| Language | LSP Server | Features |
|----------|-----------|----------|
| **Lua** | `lua_ls` | Neovim-aware runtime and plugin library for this config workspace, diagnostics, completion snippets, formatting |
| **TypeScript/JavaScript** | `vtsls` or `tsc` + `biome` | Chosen per project by `lua/editor/ts_lsp.lua`: `vtsls` (with `autoUseWorkspaceTsdk = true`) for TypeScript <= 6 or undetected versions, and native TypeScript 7+ LSP (`tsc --lsp`) for TypeScript >= 7. Biome handles formatting/linting when a Biome config exists |
| **CSS/SCSS/Less** | `cssls` + `css_variables` | Validation, formatting, CSS variables resolution |
| **Tailwind CSS** | `tailwindcss` | Class completions, lint, multi-framework |
| **HTML** | `html` | Formatting, embedded languages |
| **Astro** | `astro` | Full Astro framework support |
| **Markdown** | `marksman` | Links, references, navigation |
| **MDX** | `mdx_analizer` | MDX language server with TypeScript SDK detection; filetype registered in `after/ftdetect/mdx.lua` |
| **Rust** | `rustaceanvim` | rust-analyzer via the `rustaceanvim` plugin (not the native `lsp/rust_analyzer.lua`, which is a disabled placeholder); `crates.nvim` for `Cargo.toml` |
| **TOML** | `taplo` | TOML validation and formatting |
| **YAML** | `yamlls` | YAML validation and formatting (`yaml-language-server` schema support) |
| **JSON** | `jsonls` | Schema validation via [schemastore.nvim](https://github.com/b0o/schemastore.nvim), loaded on first JSON/YAML buffer |
| **Python** | `basedpyright` | Type checking, workspace diagnostics, completion; buffer commands `LspPyrightOrganizeImports` and `LspPyrightSetPythonPath` |
| **Bash** | `bashls` | Shell script support |
| **PHP** | `intelephense` | Completion, diagnostics, refactors, indexing |
| **Docker** | `dockerls` + `docker_language_server` + `docker_compose_language_service` | Dockerfile and Docker Compose support |
| **Structural Search** | `ast_grep` | Requires `sgconfig.yaml` in the project root |

TypeScript LSP selection is per buffer/project. The config checks the nearest `node_modules/typescript/package.json` (walking up to the project root), then falls back to the `typescript` dependency specifier in `package.json`. If the version cannot be determined, `vtsls` is used.

## 🛠️ Installation

### Prerequisites

- **Neovim** >= 0.12
- **Git**
- **Node.js + npm** (MCPHub installs `mcp-hub` globally via npm; several LSP servers run on Node)
- **ripgrep** (`rg`) for grep pickers and grug-far
- **curl** for the custom AI completion source
- **make** for building CopilotChat's `tiktoken` binary
- A [Nerd Font](https://www.nerdfonts.com/) for icons
- Language-specific toolchains as needed (e.g. `rust-analyzer` via rustup, TypeScript 7+ for the `tsc` LSP)

### AI Environment Variables

The custom `nan` provider and the AI completion source read:

```bash
export IA_API_KEY="your-api-key"
export IA_API_URL="https://api.nan.builders/v1"
```

`IA_API_URL` may be a base URL or a full `/chat/completions` endpoint. The repository's `.env` file is not loaded automatically by the configuration.

### Setup

```bash
# Backup existing config
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak

# Clone
git clone https://github.com/aescutiadev/nvim_personalconfig ~/.config/nvim

# Launch (vim.pack installs plugins automatically on startup)
nvim
```

### Post-install

```vim
:Mason                                        " Install LSP servers and tools
:checkhealth                                  " Verify everything works
:checkhealth vim.lsp                          " Check LSP setup
```

Treesitter parsers listed in `lua/config/treesitter.lua` are installed automatically when `nvim-treesitter` is installed or updated. To install manually:

```vim
:TSInstall typescript astro python
" or:
:lua require('nvim-treesitter').install({ 'typescript', 'astro', 'python' })
```

## 🗂️ Project Structure

```
.
├── init.lua                         # Entry point and load order
├── nvim-pack-lock.json              # vim.pack plugin lockfile
├── lsp/                             # Native LSP server configs (vim.lsp.Config)
│   ├── ast_grep.lua
│   ├── astro.lua
│   ├── basedpyright.lua
│   ├── bashls.lua
│   ├── biome.lua
│   ├── cssls.lua
│   ├── css_variables.lua
│   ├── docker_compose_language_service.lua
│   ├── docker_language_server.lua
│   ├── dockerls.lua
│   ├── html.lua
│   ├── intelephense.lua
│   ├── jsonls.lua
│   ├── lua_ls.lua
│   ├── marksman.lua
│   ├── mdx_analizer.lua
│   ├── rust_analyzer.lua            # Disabled placeholder (returns {})
│   ├── tailwindcss.lua
│   ├── taplo.lua
│   ├── tsc.lua                      # Native TS 7+ LSP (only for TS >= 7 projects)
│   ├── vtsls.lua                    # TypeScript <= 6 / fallback LSP
│   └── yamlls.lua
├── after/
│   ├── ftdetect/
│   │   └── mdx.lua
│   └── ftplugin/
│       ├── astro.lua
│       ├── gitcommit.lua            # spell en/es
│       ├── lua.lua
│       ├── markdown.lua             # spell en/es, conceallevel
│       ├── python.lua               # 4-space indent, textwidth 88
│       └── rust.lua                 # rustaceanvim settings, RustLsp keymaps
└── lua/
    ├── config/
    │   ├── options.lua              # vim.opt settings
    │   ├── keymaps.lua              # Global keybindings (including buffer management)
    │   ├── autocmds.lua             # Auto-commands (bigfile, format on save, last location, etc.)
    │   ├── lsp.lua                  # Diagnostics, server activation, inlay hints
    │   ├── treesitter.lua           # Parser list, PackChanged install, FileType start
    │   └── defer.lua                # Deferred setup helpers (schedule, once, on_filetype)
    ├── editor/
    │   ├── buffers.lua              # Shared listed buffer ordering helpers
    │   ├── capabilities.lua         # blink.cmp LSP capabilities injection
    │   ├── handlers.lua             # LspAttach: keymaps, document highlight, inlay hints
    │   └── ts_lsp.lua               # Per-project TypeScript version detection for vtsls/tsc
    └── pack/
        ├── plugins.lua              # devicons, nvim-lspconfig, mason bootstrap
        ├── hooks.lua                # PackChanged TSUpdate hook
        ├── ui/
        │   ├── colorscheme.lua      # tokyonight (transparent)
        │   ├── lualine.lua
        │   ├── neotree.lua
        │   ├── snack.lua
        │   └── whichkey.lua
        ├── editor/
        │   ├── ai_source.lua        # blink.cmp AI completion source
        │   ├── blink-cmp.lua
        │   ├── blink-pairs.lua
        │   ├── flash.lua
        │   ├── gitsigns.lua
        │   ├── render-markdown.lua
        │   └── vim-matchup.lua
        ├── ia/
        │   ├── copilot.lua
        │   └── mcphub.lua
        └── tools/
            ├── crates.lua
            ├── grugfar.lua
            ├── json-schemastore.lua
            ├── oklch-color-picker.lua
            ├── package-info.lua
            ├── rustaceanvim.lua
            ├── ts-autotag.lua
            └── tsc.lua
```

### Load Order

`init.lua` loads modules in this order:

1. `vim._core.ui2` (experimental UI)
2. `config.options`
3. `pack.hooks` (registers `PackChanged` hooks first)
4. `pack.plugins` (`vim.pack.add`, devicons, Mason PATH setup)
5. `pack.editor.blink-cmp`, `pack.editor.blink-pairs`, `pack.editor.gitsigns`
6. `config.treesitter`, `config.autocmds`, `config.keymaps`
7. `pack.tools.json-schemastore` (must register its FileType autocmd before `config.lsp`)
8. `config.lsp`, `pack.tools.rustaceanvim`
9. UI modules (`colorscheme`, `lualine`, `snack`), AI modules (`mcphub`, `copilot`), `neotree`
10. Remaining tool/editor plugins (`flash`, `grug-far`, `crates`, `package-info`, `oklch-color-picker`, `ts-autotag`, `tsc`, `vim-matchup`, `render-markdown`, `which-key`)

`vim.pack` has no lazy-loading: all installed plugins are on the runtimepath at startup. Startup work is deferred with `config/defer.lua` using `vim.schedule` (after the first draw) or FileType autocmds.

## ⌨️ Key Mappings

**Leader**: `<Space>` · **Local leader**: `.`

### General

| Key | Action |
|-----|--------|
| `jk` | Exit insert mode |
| `<leader>w` / `<leader>W` | Save file / Save all |
| `<leader>q` / `<leader>Q` | Quit window / Quit Neovim |
| `<leader>nc` | Clear search highlights |
| `<Esc>` | Clear search highlights (normal mode) |
| `q` | Confirm before starting macro recording |
| `<C-y>` / `<C-e>` | Accept / cancel completion |
| `<C-Space>` | Trigger LSP completion manually |

### Editing

| Key | Action |
|-----|--------|
| `<A-j>` / `<A-k>` | Move line/selection down/up |
| `<` / `>` (visual) | Indent keeping selection |
| `<leader>y` / `<leader>p` | System clipboard copy/paste (normal/visual) |
| `<leader>Y` | Copy line to system clipboard |
| `<leader>cf` | Format buffer with LSP (normal/visual) |
| `<leader>uf` | Toggle format on save (off by default) |
| `<leader>v` | Pick color under cursor (oklch-color-picker) |

### Buffers

| Key | Action |
|-----|--------|
| `<Tab>` / `<S-Tab>` | Open buffer picker at first/last item |
| `<leader>,` | Buffers picker |
| `<leader>fb` | Buffers picker (excluding current) |
| `<leader>x` | Delete current buffer |
| `<leader>X` | Force delete current buffer |
| `<leader>bd` | Delete all buffers except current |
| `<leader>bb` | List buffers |
| `<leader>bp` | Go to previous buffer |
| `<leader>b<` / `<leader>b>` | Move buffer left / right in ordering |

### File Navigation (Snacks)

| Key | Action |
|-----|--------|
| `,` | Find files |
| `<leader>fs` | Smart find files |
| `<leader>fc` | Find config file |
| `<leader>fg` | Find git files |
| `<leader>fp` | Projects |
| `<leader>fr` | Recent files |
| `<leader>/` | Live grep |
| `<leader>sg` | Grep |
| `<leader>sb` | Buffer lines |
| `<leader>sB` | Grep open buffers |
| `<leader>sw` | Grep current word / visual selection |
| `<leader>:` / `<leader>sc` | Command history |
| `<leader>n` | Notification history |
| `<leader>s"` | Registers |
| `<leader>s/` | Search history |
| `<leader>sa` | Autocmds |
| `<leader>sC` | Commands |
| `<leader>sh` / `<leader>sH` | Help pages / Highlights |
| `<leader>si` / `<leader>sj` / `<leader>sk` | Icons / Jumps / Keymaps |
| `<leader>sl` / `<leader>sq` / `<leader>sR` | Loclist / Quickfix list / Resume picker |
| `<leader>sm` / `<leader>sM` | Marks / Man pages |
| `<leader>su` | Undo history |
| `<leader>uC` | Colorschemes |
| `<leader>sS` / `<leader>ss` | LSP workspace symbols / LSP document symbols |

### File Explorer (Neo-tree)

| Key | Action |
|-----|--------|
| `<leader>e` | Toggle Neo-tree (left) |
| `<leader><leader>` | Toggle Neo-tree (float) |

Neo-tree also provides its own mappings (open, add, delete, rename, copy/cut/paste, preview, fuzzy finder, git status actions). Press `?` inside Neo-tree for help.

### LSP (go-to and built-in maps)

| Key | Action |
|-----|--------|
| `gd` | Go to definition (Snacks picker) |
| `gD` | Go to declaration (Snacks picker) |
| `gI` | Go to implementation (Snacks picker) |
| `gy` | Go to type definition (Snacks picker) |
| `grr` | References (Snacks picker) |
| `gai` / `gao` | Incoming / outgoing calls (Snacks picker) |
| `gK` | Signature help |
| `K` | Hover documentation (built-in; overridden in Rust buffers by rustaceanvim) |
| `grn` | Rename (built-in 0.12) |
| `gra` | Code action (built-in 0.12) |
| `grt` | Type definition (built-in 0.12) |
| `grx` | Run codelens (built-in 0.12) |
| `gO` | Document symbols (built-in 0.12) |
| `<C-s>` | Signature help in insert mode (built-in 0.12) |

### LSP (`<leader>l`)

| Key | Action |
|-----|--------|
| `<leader>ld` | Go to definition |
| `<leader>lD` | Go to declaration |
| `<leader>lr` | References |
| `<leader>li` | Implementations |
| `<leader>lt` | Type definition |
| `<leader>lI` | Incoming calls |
| `<leader>lO` | Outgoing calls |
| `<leader>la` | Code action (normal/visual) |
| `<leader>ln` | Rename symbol |
| `<leader>lf` | Format with LSP (normal/visual) |
| `<leader>lk` | Hover documentation |
| `<leader>ls` | Signature help |
| `<leader>lS` | Document symbols |
| `<leader>lW` | Workspace symbols |
| `<leader>ll` | Diagnostic float |
| `<leader>lq` | Diagnostics to location list |
| `<leader>lR` | Restart LSP for current buffer |
| `<leader>ca` | Rust code action (Rust buffers only) |

### Git

| Key | Action |
|-----|--------|
| `<leader>gg` | Lazygit |
| `<leader>gB` | Git browse (normal/visual) |
| `<leader>gb` / `<leader>gl` / `<leader>gL` | Branches / Log / Log for line |
| `<leader>gs` / `<leader>gS` | Status / Stash |
| `<leader>gd` / `<leader>gf` | Diff hunks / Log for file |
| `<leader>gi` / `<leader>gI` | GitHub issues (open) / (all) |
| `<leader>gp` / `<leader>gP` | GitHub PRs (open) / (all) |
| `]c` / `[c` | Next / previous git change |
| `<leader>hs` / `<leader>hr` | Stage / reset hunk (normal/visual) |
| `<leader>hS` / `<leader>hR` | Stage / reset buffer |
| `<leader>hp` / `<leader>hi` | Preview hunk / inline preview |
| `<leader>hb` / `<leader>hB` | Blame line / toggle blame |
| `<leader>ht` / `<leader>hw` | Toggle current line blame / word diff |
| `<leader>hd` / `<leader>hD` | Diff against index / last commit |
| `<leader>hq` / `<leader>hQ` | Hunk quickfix list (file) / (repo) |
| `ih` | Select hunk (operator/visual) |

### Search & Replace (grug-far)

| Key | Action |
|-----|--------|
| `<leader>rs` | Search/replace workspace |
| `<leader>re` | Search/replace filetype |
| `<leader>rf` | Search/replace current file |
| `<leader>rw` | Replace current word |
| `<leader>r` (visual) | Replace visual selection |
| `s` / `S` | Flash jump / Flash Treesitter (normal/visual/operator) |
| `r` / `R` | Flash remote (operator) / Treesitter search (operator/visual) |
| `<C-s>` | Toggle Flash search (command mode) |

### Diagnostics

| Key | Action |
|-----|--------|
| `<leader>ll` | Diagnostic float (LSP buffers) |
| `<leader>lq` | Diagnostics to location list (LSP buffers) |
| `<leader>sd` | All diagnostics (picker) |
| `<leader>sD` | Buffer diagnostics (picker) |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>ud` | Toggle diagnostics |

### UI Toggles

| Key | Action |
|-----|--------|
| `<leader>z` / `<leader>Z` | Zen mode / Zoom |
| `<leader>uf` | Toggle format on save |
| `<leader>uh` | Toggle inlay hints (global) |
| `<leader>uH` | Toggle inlay hints for current buffer (LSP buffers supporting inlay hints) |
| `<leader>ud` | Toggle diagnostics |
| `<leader>ul` / `<leader>uL` | Toggle line numbers / relative numbers |
| `<leader>uw` | Toggle word wrap |
| `<leader>us` | Toggle spell check |
| `<leader>uc` | Toggle conceallevel |
| `<leader>uT` | Toggle treesitter |
| `<leader>ug` / `<leader>uD` | Toggle indent / dim |
| `<leader>ub` | Toggle dark background |
| `<leader>un` | Dismiss all notifications |
| `<leader>N` | Open Neovim news |
| `<leader>.` / `<leader>S` | Scratch buffer / select scratch buffer |

### Windows & Splits

| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Navigate between splits |
| `<C-Up/Down/Left/Right>` | Resize splits |
| `<leader>sv` / `<leader>sh` | Split vertical / horizontal |
| `<leader>se` | Equalize split sizes |
| `<leader>sx` | Close current split |

### Terminal

| Key | Action |
|-----|--------|
| `<leader>tt` | Toggle terminal |
| `<leader>cR` | Rename file |

### AI (CopilotChat)

| Key | Action |
|-----|--------|
| `<leader>aa` | Toggle chat |
| `<leader>ao` | Open chat |
| `<leader>ac` | Close chat |
| `<leader>ax` | Reset chat |
| `<leader>as` | Stop generation |
| `<leader>am` | Select model |
| `<leader>ap` | Prompt actions |
| `<leader>aS` | Save chat |
| `<leader>aL` | Load chat |
| `<leader>aq` | Quick chat (buffer) |
| `<leader>ah` | Open MCPHub UI |
| `<leader>af` (visual) | Fix code |
| `<leader>ae` (visual) | Explain code |
| `<leader>at` (visual) | Generate tests |
| `<leader>ad` (visual) | Generate docs |
| `<leader>ar` (visual) | Review code |
| `<leader>aO` (visual) | Optimize code |
| `<leader>aC` (visual) | Generate commit message |

### TypeScript Commands (tsc.nvim)

| Command | Action |
|---------|--------|
| `:TSC` | Run TypeScript project diagnostics |
| `:TSCStop` | Stop running TSC check |
| `:TSCOpen` | Open quickfix list |
| `:TSCClose` | Close quickfix list |

### Python Commands (basedpyright)

| Command | Action |
|---------|--------|
| `:LspPyrightOrganizeImports` | Organize imports in current buffer |
| `:LspPyrightSetPythonPath <path>` | Reconfigure basedpyright with a Python path |

## 🔧 Customization

### Adding a New Language

1. Create `lsp/<server_name>.lua` at the config root:
   ```lua
   ---@type vim.lsp.Config
   return {
     cmd = { 'server-binary', '--stdio' },
     filetypes = { 'your_language' },
     root_markers = { 'config.json', '.git' },
     settings = {},
   }
   ```

2. Add the server name to the `servers` list in `lua/config/lsp.lua`:
   ```lua
   local servers = {
     -- existing servers...
     "server_name",
   }
   ```

   If the binary is not executable, the server is skipped and a warning is shown at startup.

3. Add the Treesitter parser to the `parsers` list in `lua/config/treesitter.lua`. Parsers are installed when `nvim-treesitter` is installed/updated; you can also run:
   ```vim
   :TSInstall your_language
   ```

4. Optionally create `after/ftplugin/<filetype>.lua` for buffer-local settings, or `after/ftdetect/<name>.lua` for custom filetype detection.

### Adding a New Plugin

`vim.pack` is used instead of lazy.nvim. Create a file in the appropriate domain subdirectory:

```lua
-- lua/pack/editor/my-plugin.lua
vim.pack.add({
  "https://github.com/author/my-plugin.nvim",
})

require("my-plugin").setup({
  -- options
})
```

Then require the module from `init.lua`, or defer its setup:

```lua
require("pack.editor.my-plugin")

-- or defer setup after startup:
require("config.defer").run("my-plugin", function()
  require("my-plugin").setup({})
end)
```

Notes:
- Plugins installed through `vim.pack.add()` are immediately available on the runtimepath at startup; there is no lazy-loading mechanism.
- For install/update build steps, use a `PackChanged` autocmd (see `blink-cmp.lua`, `blink-pairs.lua`, `copilot.lua`, `mcphub.lua`, `treesitter.lua`).
- Update plugins with `:lua vim.pack.update()`; versions are recorded in `nvim-pack-lock.json`.

### MCPHub (per-project MCP servers)

- Global config: `~/.config/mcphub/servers.json`
- Workspace config is enabled by MCPHub defaults and looks for `.mcphub/servers.json`, `.vscode/mcp.json`, or `.cursor/mcp.json` in the project.
- Manage servers with `:MCPHub` or `<leader>ah`.
- The `mcp-hub` binary is installed globally via npm when the plugin is installed or updated (`use_bundled_binary = false`).

## 📄 Big File Optimization

Files larger than **1MB** automatically disable:
- Syntax highlighting and Treesitter (`syntax clear`, `vim.treesitter.stop`)
- LSP (attached clients are detached)
- Folds (switches to manual)
- Spell, list, conceal
- Matchparen (`NoMatchParen`)
- Reduced undo levels (100)
- `swapfile = false` and `synmaxcol = 0`

A `⚡ Archivo grande detectado: features desactivadas` notification appears when active.

## 🐛 Troubleshooting

| Issue | Command |
|-------|---------|
| LSP not starting | `:checkhealth vim.lsp` · check missing-binary warning · `:Mason` |
| Plugins not updating | `:lua vim.pack.update()` · check `nvim-pack-lock.json` |
| Missing LSP server | `:MasonInstall <server>` |
| Treesitter errors / missing parser | `:TSUpdate` · `:TSInstall <language>` |
| Startup time | `nvim --startuptime startup.log` |
| MCP servers | `:MCPHub` |
| MCPHub binary missing | `npm install -g mcp-hub@latest` |
| AI provider / completion failing | Verify `IA_API_KEY` and `IA_API_URL` are exported |
| blink.cmp fuzzy matching changed | `:lua require('blink.cmp').build():pwait()` |

### Reset

```bash
rm -rf ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
nvim  # Reinstalls plugins via vim.pack and rebuilds hooks
```

Note: this also removes Mason-installed binaries and Treesitter parsers, so you will need to reinstall them with `:Mason` and `:TSInstall` / the automatic parser installation.

## Wiki

<a href="https://deepwiki.com/aescutiadev/nvim_personalconfig"><img src="https://deepwiki.com/badge.svg" alt="Ask DeepWiki"></a>

## 📝 License

GPL-3.0 License. See [LICENSE](LICENSE) for details.
