# Neovim Configuration

A modern, modular Neovim configuration built with Lua and [lazy.nvim](https://github.com/folke/lazy.nvim) plugin manager.

## Overview

This configuration transforms Neovim into a full-featured IDE with:

- **Modern plugin manager** (lazy.nvim) with lazy loading for fast startup
- **LSP support** for 15+ languages (Rust, Go, TypeScript, Python, etc.)
- **Intelligent completion** with blink.cmp (Rust-based engine)
- **Powerful debugging** with nvim-dap and custom adapters
- **AI assistance** with Avante and OpenRouter
- **Git workflow** integration (Gitsigns, Neogit, DiffBandit)
- **File navigation** with snacks.nvim picker
- **Image viewing** with snacks.nvim for directly opened PNG, JPG, WebP, and other supported formats

## Requirements

- Neovim 0.12+ (required by Avante)
- Git
- Make, a C/C++ compiler, Perl and Rust with Cargo to build Avante's native libraries
- For Tree-sitter parsers: `tree-sitter` CLI 0.26.1+, `curl`, `tar`, and a C compiler on `PATH`
- For JavaScript and TypeScript debugging: `node` and `js-debug` on `PATH` (`vscode-js-debug` provides `js-debug` on Nix).
- For Python debugging: `python3` on `PATH` with `debugpy` installed. Verify with `python3 -m debugpy --version`.
- A [Nerd Font](https://www.nerdfonts.com/) for icons
- For image viewing: a Kitty graphics protocol-compatible terminal such as Kitty or Ghostty; ImageMagick for formats other than PNG. Use `:checkhealth snacks` to diagnose rendering issues.

## Installation

```bash
# Backup existing config
mv ~/.config/nvim ~/.config/nvim.bak

# Clone this repository
git clone <repo-url> ~/.config/nvim

# Start Neovim - plugins will auto-install
nvim
```

On startup, `nvim-treesitter` installs missing parsers from the list in
[`lua/plugins/treesitter.lua`](lua/plugins/treesitter.lua) in the background. Let installation
finish before quitting. The list uses parser names (e.g. `tsx` for `typescriptreact`)
and does not restrict highlighting to those languages.

When lazy.nvim updates `nvim-treesitter`, it runs `:TSUpdate` to keep the installed
parsers in sync with the plugin's queries. Restart Neovim after the update finishes
to load the new parsers.

## Structure

```
~/.config/nvim/
├── init.lua                    # Entry point
├── after/ftplugin/             # Filetype-specific settings and shortcuts
│   ├── json.lua                # Format with Conform
│   ├── markdown.lua            # Wrapping and task checkboxes
│   └── qf.lua                  # Quickfix and location lists
├── lua/
│   ├── config/                 # Neovim configuration
│   │   ├── options.lua         # Editor settings
│   │   ├── keymaps.lua         # Global keymaps
│   │   ├── autocmds.lua        # Editor events and filetype detection
│   │   └── lazy.lua            # Plugin manager setup
│   ├── debugging/              # Modular debugging config
│   │   ├── adapters.lua
│   │   ├── configurations.lua
│   │   ├── layouts.lua         # Debugger pane sizes and positions
│   │   └── ui.lua              # Open, close, toggle, and reset debugger panes
│   ├── features/               # Custom Neovim features
│   │   ├── arktype.lua         # ArkType highlighting
│   │   ├── deleted_file.lua    # Keep buffers open for deleted files
│   │   └── file_reference.lua  # Copy file and line references
│   └── plugins/                # Plugin configurations
│       ├── ui.lua              # Theme, key hints, bufferline, and statusline
│       ├── editor.lua          # Markdown rendering and navigation
│       ├── treesitter.lua      # Parser installation and highlighting
│       ├── lsp.lua             # Language servers
│       ├── completion.lua      # Autocompletion
│       ├── debugging.lua       # DAP debugger
│       ├── avante.lua          # AI chat and editing
│       ├── minuet.lua          # AI inline completion
│       ├── git.lua             # Git integration
│       ├── testing.lua         # Test runner
│       ├── formatting.lua      # Code formatting
│       ├── snacks.lua          # Picker, explorer, dashboard
│       └── ...                 # More specialized plugins
└── snippets/                   # Custom snippets
```

## Key Features

### 1. Language Support

| Language              | LSP           | Formatting     | Debugging | Testing   |
| --------------------- | ------------- | -------------- | --------- | --------- |
| Lua                   | lua_ls        | stylua         | -         | -         |
| Rust                  | rust-analyzer | rustfmt        | rust-gdb  | native    |
| Go                    | gopls         | gofmt          | delve     | gotestsum |
| TypeScript/JavaScript | tsrs          | biome/prettier | pwa-node  | vitest    |
| Svelte                | svelte        | prettier/biome | pwa-node  | -         |
| Python                | ruff          | ruff_format    | debugpy   | -         |

### 2. Key Mappings

**Leader key:** `<Space>`

#### File Navigation

- `<leader>e` - File explorer
- `<leader>f` - Find files
- `<leader>p` - Select a project and open its directory tree in the current tab
- `<leader>sb` - Search buffers
- `<leader>sg` - Search Git status
- `<leader>st` - Search text (grep)

The file explorer opens as a float and closes when a file is selected or focus
moves to another window, including when opening a directory from Neogit.

#### Editing

- `<C-y>` - Copy a file reference relative to the current working directory. Normal mode copies `path/to/file:10`. Visual mode copies the selected lines, e.g. `path/to/file:10-15`.
- `<leader>/` - Toggle line comments in normal or visual mode (native Neovim)
- `<leader>c` - Close buffer while preserving window layout (Snacks)
- `<M-3>` - Toggle floating terminal in normal, insert, or terminal mode (Snacks)

#### LSP

- `<leader>lr` - Rename symbol
- `<leader>la` - Code action
- `<leader>lf` - Format document
- `gd` - Go to definition
- `gr` - Find references
- `K` - Hover documentation

#### Git

- `<leader>gg` - Open Neogit
- `<leader>gd` - Open [DiffBandit](https://github.com/CoreyKaylor/diffbandit.nvim) with the file list and side-by-side changes
- `:DiffBandit current` - Diff the current file; `:DiffBandit git --staged` shows staged changes only
- From the file list, press `<CR>` to focus the diff. Use `[f` / `]f` for files and `[c` / `]c` for hunks.
  `gzp` toggles the panel, `g?` shows shortcuts, and `q` closes the view.
- `-` stages or unstages a hunk in the diff or a file in the list. In the commit message window, `-` toggles amend mode.
- `:DiffBandit merge` - Resolve the current file's conflicts. `>>` takes local, `<<` takes incoming, and `gb` takes both.
  Use `:w` in the result pane to save and stage the resolution.
- In ordinary conflict buffers: `co` accepts current, `ct` accepts incoming, `cb` accepts both

Neogit's diff popup doesn't show stashes with DiffBandit. Use `:DiffBandit stashes` and press `<CR>` to review one.
Neogit's stage action won't open the conflict resolver. Press `<leader>gd` and select the conflicted file instead.

#### Debugging

To debug a standalone `.ts` file, set a breakpoint with `<leader>db`, press
`<leader>dc`, and choose **Launch file**. This runs the file directly with
Node.js (tested on Node 26). Use explicit `.ts` extensions for local imports.
Node strips types without compiling the file, so this profile doesn't support
syntax that needs compilation, such as enums or JSX.

- `<leader>db` - Toggle breakpoint
- `<leader>dc` - Continue/start debugging
- `<leader>di` - Step into
- `<leader>do` - Step over
- `<leader>dt` - Terminate
- `<leader>du` - Toggle the debugger UI globally: close all managed debugger panes
  if any tab has them open; otherwise open in the current tab using the sizes and
  proportions in `lua/debugging/layouts.lua`. Before closing panes in a tab with
  no editor window, restore the first listed non-DAP buffer in an editor split,
  or create an empty `[No Name]` buffer if none exists. The active tab is preserved.
  Partially closed debugger layouts close together on the next toggle.
  Standalone `:DapToggleRepl` windows stay open and do not count as editor windows
  when deciding whether to restore an editor.
- `<leader>dR` - Close debugger panes across tabs and rebuild the complete
  configured layout in the current tab, repairing missing panes and resized splits.

Starting or attaching a debug session preserves existing pane sizes and does not
insert editor splits into UI-only tabs. Editor restoration happens only when
closing the debugger panes.

#### Testing

- `<leader>tt` - Run test under cursor
- `<leader>tf` - Run tests in file
- `<leader>ts` - Toggle test summary
- `<leader>td` - Debug test

#### AI Assistant

[Avante](https://github.com/avante-corp/avante.nvim) defaults to **GPT-6.3 Astra**
for chat through your ChatGPT subscription. Run `:Avante chatgpt login` once
in Neovim, even if you're signed into the Codex CLI. Avante stores its own
sign-in and uses your plan's Codex allowance. No OpenAI API key is required.
The first build can take several minutes. Use `:AvanteBuild source=true` to
rebuild Avante's native libraries.

- `<leader>at` toggles the right-hand chat sidebar.
- `<leader>an` starts a new chat.
- `<leader>ah` opens Avante's local chat history for this project.
- `<leader>as` in visual mode asks about the selected lines.
- `<leader>am` switches chat profiles. Use `chatgpt` (high reasoning, the default)
  for everyday development or `chatgpt_xhigh` (extra high) for complex debugging,
  refactoring, and architecture work. Both use your ChatGPT subscription.
  Switching profiles in the sidebar starts a new chat. Use `<leader>ah` to
  resume a previous chat with its saved profile.
- `<leader>aM` selects a model for the active chat profile.
- `<leader>aS` stops the current request.
- In the chat, press `<C-s>` in insert mode to send. In normal mode, use `ga`
  for models and `gh` for history. Type `/` for commands or `@` for mentions.

Avante runs its own tools and prompts for approval when a tool needs permission.

**Inline edits** always use [Qwen4 35B A3B through OpenRouter](https://openrouter.ai/qwen/qwen4-35b-a3b)
with low reasoning effort and Makora FP4 routing. Set `OPENROUTER_API_KEY`
before launching Neovim. Select lines, press `<leader>ae`, enter an instruction
and press `<C-s>`. Avante sends the buffer and selected lines to OpenRouter and
applies the edit in place without a preview. Press `u` in normal mode to undo.

#### AI Completion

[Minuet](https://github.com/milanglacier/minuet-ai.nvim) provides AI completions
as ghost text alongside blink.cmp. The default model is `deepseek-flash` through
[DeepSeek's fill-in-the-middle API](https://api-docs.deepseek.com/guides/fim_completion/).
Set `DEEPSEEK_API_KEY` in your shell before launching Neovim. To also use
[Granite 4.2 8B through OpenRouter](https://openrouter.ai/ibm-granite/granite-4.2-8b),
set `OPENROUTER_API_KEY` before launching Neovim, then select a configured model:

- `:Minuet change_preset granite` - Use Granite through OpenRouter's chat API,
  with reasoning disabled for faster completions
- `:Minuet change_preset deepseek` - Use DeepSeek Flash for fill-in-the-middle completion

Use Tab after `:Minuet change_preset ` to complete preset names. Selection lasts
for the current session. Restarting Neovim restores DeepSeek Flash. The built-in
`:Minuet change_model` picker uses Minuet's model catalog, which may omit newer
models; use the presets above to switch between these configured models.

Insert mode uses these Minuet bindings (`M` is Meta, usually Alt):

- `<M-a>` (Alt+a) - Accept the entire suggestion
- `<M-Tab>` (Alt+Tab) - Request a suggestion, or accept one line if one is visible
- `<M-l>` (Alt+l) - Accept one line
- `<M-z>` (Alt+z) - Choose how many lines to accept
- `<M-y>` (Alt+y) - Request completion, or cycle to the next suggestion
- `<M-[>` / `<M-]>` (Alt+[ / Alt+]) - Cycle suggestions, or request completion
  when none is visible
- `<M-e>` (Alt+e) - Dismiss the suggestion

Minuet asks for one suggestion per request. Granite may occasionally return
multiple suggestions. Dismiss a suggestion
before requesting a different one. AI requests are
manual only, including after the first request. Typing, pausing, and moving the
cursor do not request new AI completions. Holding Alt alone cannot trigger a
request through Neovim's terminal input. If Alt+Tab is intercepted by the
desktop or terminal, use Alt+y to request and Alt+l to accept one line. Pressing
Alt+Tab again while a request is pending starts a new request. A pending result
may appear after moving the cursor or changing buffers, or after dismissing
while waiting.
Blink uses its default keybindings, plus `<C-j>` / `<C-k>` to navigate its completion
menu. With the menu closed, `<C-k>` toggles signature help. AI ghost text remains
visible while the menu is open.

Minuet sends the current buffer's surrounding text to the selected provider,
including nearby comments, but does not include LSP symbols or other files.
For future project-aware completion, evaluate [VectorCode](https://github.com/Davidyz/VectorCode)
and Minuet's [retrieval recipes](https://github.com/milanglacier/minuet-ai.nvim/blob/main/recipes.md#integration-with-vectorcode).
The FIM template must match the selected model.

#### Markdown

- `<M-x>` (Alt+x) - Add an unchecked checkbox to a list item, or toggle an existing
  task checkbox between `[ ]` and `[x]`.
  The buffer-local mapping loads only for Markdown via `after/ftplugin/markdown.lua`.
  Uses Neovim's native Tree-sitter API and the Markdown parser; code blocks and
  non-list text are left unchanged.

### 3. Plugins

**Core:**

- [kanagawa](https://github.com/rebelot/kanagawa.nvim) - Color scheme
- [snacks.nvim](https://github.com/folke/snacks.nvim) - Picker, explorer, dashboard
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) - Buffer tabs
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) - Status line
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - Syntax highlighting

**Development:**

- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - LSP configuration
- [blink.cmp](https://github.com/Saghen/blink.cmp) - Autocompletion
- [conform.nvim](https://github.com/stevearc/conform.nvim) - Code formatting
- [nvim-dap](https://github.com/mfussenegger/nvim-dap) - Debugging
- [neotest](https://github.com/nvim-neotest/neotest) - Testing

**Productivity:**

- [Avante.nvim](https://github.com/avante-corp/avante.nvim) - AI chat and inline editing
- [hurl.nvim](https://github.com/jellydn/hurl.nvim) - HTTP testing

**Git:**

- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) - Git signs
- [neogit](https://github.com/NeogitOrg/neogit) - Git interface

## Tips and Tricks

See [IDE Tips and Tricks](TIPS_AND_TRICKS.md) for search workflows and useful picker syntax.

## Customization

### Adding a Language Server

Edit `lua/plugins/lsp.lua`:

```lua
vim.lsp.config['myserver'] = {
  cmd = { 'myserver', '--stdio' },
  root_markers = { '.git', 'package.json' },
  filetypes = { 'myfiletype' },
}
vim.lsp.enable('myserver')
```

### Adding Formatters

Edit `lua/plugins/formatting.lua`:

```lua
formatters_by_ft = {
  mylang = { 'myformatter' },
}
```

## License

MIT License - Feel free to use and modify as needed.
