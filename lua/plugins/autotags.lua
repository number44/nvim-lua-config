return {
  -- Auto-close and auto-rename HTML/CSS/JS tags using Treesitter
  {
    "windwp/nvim-ts-autotag",
    config = function()
      require("nvim-ts-autotag").setup({
        opts = {
          enable_close = true,           -- Auto close tags
          enable_rename = true,          -- Auto rename pairs of tags
          enable_close_on_slash = true,  -- Auto close on trailing </
        }
      })
    end,
  },
  -- General auto-pairing for brackets (), {}, []
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  }
}