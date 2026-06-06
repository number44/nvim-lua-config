return {
  -- Syntax highlighting and indentation for all languages


  -- LSP Configuration & Auto-installation
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      require("mason").setup()
      
      local lspconfig = require("lspconfig")
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      require("mason-lspconfig").setup({
        ensure_installed = { "clangd", "zls", "pyright", "gopls", "phpactor", "cssls", "html", "ts_ls", "rust_analyzer" },
        -- Modern way to loop and configure your language servers safely:
        handlers = {
          function(server_name)
            lspconfig[server_name].setup({ capabilities = capabilities })
          end,
        }
      })
    end,
  },
}