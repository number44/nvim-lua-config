return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { 
        "typescript", "tsx", "javascript", -- TS/JS
        "html", "css",                     -- Web frontend
        "go", "gomod", "gowork", "gosum"   -- Golang ecosystem
      },
      highlight = { enable = true },
    })
  end,
}