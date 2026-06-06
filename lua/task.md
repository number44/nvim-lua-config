Create plugin files 

~/.config/nvim/
├── init.lua
└── lua/
    └── plugins/
        ├── treesitter.lua     # Syntax highlighting (HTML, CSS, Go, TS)
        ├── lsp.lua            # Mason, nvim-lspconfig, and LSP servers
        ├── formatting.lua     # Conform.nvim (Auto-formatting on save)
        └── completion.lua     # nvim-cmp or blink.cmp (Autocomplete dropdown)
