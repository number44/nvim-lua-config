# Minimal Modern Neovim Cheatsheet

This cheatsheet assumes the following setup:

* lazy.nvim
* native Neovim LSP (`vim.lsp.*`)
* Mason
* Telescope
* nvim-cmp
* gitsigns
* no Tree-sitter

---

# Starting Neovim

Open current directory:

```bash
nvim .
```

Open specific file:

```bash
nvim main.py
```

Open multiple files:

```bash
nvim file1.txt file2.txt
```

---

# Modes

| Mode    | Meaning                 |
| ------- | ----------------------- |
| Normal  | Navigation and commands |
| Insert  | Typing text             |
| Visual  | Selecting text          |
| Command | `:` commands            |

---

# Entering Modes

| Key      | Action               |
| -------- | -------------------- |
| `i`      | Insert before cursor |
| `a`      | Insert after cursor  |
| `o`      | New line below       |
| `O`      | New line above       |
| `Esc`    | Back to Normal mode  |
| `v`      | Visual mode          |
| `V`      | Visual line mode     |
| `Ctrl-v` | Visual block mode    |
| `:`      | Command mode         |

---

# Basic Movement

| Key      | Action         |
| -------- | -------------- |
| `h`      | Left           |
| `j`      | Down           |
| `k`      | Up             |
| `l`      | Right          |
| `w`      | Next word      |
| `b`      | Previous word  |
| `0`      | Start of line  |
| `$`      | End of line    |
| `gg`     | Top of file    |
| `G`      | Bottom of file |
| `Ctrl-d` | Half-page down |
| `Ctrl-u` | Half-page up   |

---

# Saving and Quitting

| Command     | Action              |
| ----------- | ------------------- |
| `:w`        | Save                |
| `:q`        | Quit                |
| `:wq`       | Save and quit       |
| `:q!`       | Quit without saving |
| `<leader>w` | Save                |
| `<leader>q` | Quit                |

Leader key is:

```text
Space
```

Example:

```text
Space + w
```

---

# Copy / Paste / Delete

| Key      | Action           |
| -------- | ---------------- |
| `yy`     | Copy line        |
| `p`      | Paste after      |
| `P`      | Paste before     |
| `dd`     | Delete line      |
| `x`      | Delete character |
| `u`      | Undo             |
| `Ctrl-r` | Redo             |

---

# Searching

Search forward:

```text
/foo
```

Search backward:

```text
?foo
```

Next result:

```text
n
```

Previous result:

```text
N
```

---

# Telescope

## Find files

```text
Space + f + f
```

Equivalent:

```vim
:Telescope find_files
```

## Live grep

```text
Space + f + g
```

Equivalent:

```vim
:Telescope live_grep
```

Useful workflow:

1. `Space ff`
2. type filename
3. Enter

---

# Buffers

A buffer is an open file.

## Next buffer

```text
:bnext
```

## Previous buffer

```text
:bprev
```

## List buffers

```text
:ls
```

## Open buffer by number

```text
:buffer 3
```

---

# Windows and Splits

## Horizontal split

```text
:split
```

## Vertical split

```text
:vsplit
```

## Move between splits

| Key        | Action      |
| ---------- | ----------- |
| `Ctrl-w h` | Left split  |
| `Ctrl-w j` | Lower split |
| `Ctrl-w k` | Upper split |
| `Ctrl-w l` | Right split |

## Close split

```text
:close
```

---

# Tabs

## New tab

```text
:tabnew
```

## Next tab

```text
:tabnext
```

## Previous tab

```text
:tabprev
```

---

# LSP (Language Server)

Works for:

* Python
* Lua
* C/C++
* any installed language server

---

# Diagnostics

## Show diagnostics

```text
:lua vim.diagnostic.open_float()
```

## Next diagnostic

```text
]d
```

## Previous diagnostic

```text
[d
```

---

# Go To

| Command | Action              |
| ------- | ------------------- |
| `gd`    | Go to definition    |
| `grr`   | References          |
| `gri`   | Implementations     |
| `K`     | Hover documentation |

---

# Rename Symbol

```text
:lua vim.lsp.buf.rename()
```

---

# Format File

```text
:lua vim.lsp.buf.format()
```

---

# Completion (nvim-cmp)

| Key      | Action              |
| -------- | ------------------- |
| `Enter`  | Accept completion   |
| `Ctrl-n` | Next suggestion     |
| `Ctrl-p` | Previous suggestion |

---

# Mason

Open Mason:

```vim
:Mason
```

Install language servers.

Examples:

* pyright
* lua_ls
* clangd
* rust_analyzer
* ts_ls

---

# Git Signs

Shows:

* added lines
* modified lines
* deleted lines

inside the sign column.

Useful commands:

```vim
:Gitsigns preview_hunk
```

```vim
:Gitsigns blame_line
```

---

# Plugin Management

## Open Lazy

```vim
:Lazy
```

## Sync plugins

```vim
:Lazy sync
```

## Update plugins

```vim
:Lazy update
```

---

# Useful Native Commands

Reload config:

```vim
:source $MYVIMRC
```

Check health:

```vim
:checkhealth
```

Open config:

```vim
:e ~/.config/nvim/init.lua
```

---

# Recommended External Tools

Ubuntu:

```bash
sudo apt install ripgrep fd-find
```

These improve Telescope performance.

---

# Suggested Workflow

## Open project

```bash
nvim .
```

## Find files

```text
Space ff
```

## Search text

```text
Space fg
```

## Jump to definition

```text
gd
```

## Hover docs

```text
K
```

## Format file

```vim
:lua vim.lsp.buf.format()
```

## Save

```text
Space w
```

---

# Minimal Philosophy

Avoid adding plugins until:

* you repeatedly need a feature
* native Neovim cannot solve it cleanly
* workflow friction becomes measurable

A fast stable setup is usually better than a highly customized fragile setup.

---

# Good Next Additions (Optional)

Only if needed later:

| Plugin       | Purpose               |
| ------------ | --------------------- |
| oil.nvim     | File explorer         |
| conform.nvim | Better formatting     |
| mini.nvim    | Small utility modules |
| flash.nvim   | Better navigation     |
| trouble.nvim | Diagnostics panel     |

---

# Important Config Paths

| Path                   | Purpose |
| ---------------------- | ------- |
| `~/.config/nvim/`      | Config  |
| `~/.local/share/nvim/` | Plugins |
| `~/.cache/nvim/`       | Cache   |
| `~/.local/state/nvim/` | State   |

---

# Updating Neovim

Check version:

```bash
nvim --version
```

You should ideally use:

```text
0.11+
```

---

# Exit Vim Panic Sequence

If stuck:

1. Press `Esc`
2. Type:

```text
:q!
```

3. Press Enter

