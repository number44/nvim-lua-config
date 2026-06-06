return {
  "luukvbaal/nnn.nvim",
  config = function()
    require("nnn").setup({
      picker = {
        cmd = "nnn -e",       -- Use nnn with text-editor mode enabled
        style = { border = "rounded" }, -- Floating window border style
        layout = "float",     -- Open in a floating window ('float', 'split', or 'vsplit')
      },
      replace_netrw = "picker", -- Automatically replace default netrw explorer
    })

    -- Map a hotkey to toggle nnn (e.g., <leader>n)
    
   vim.keymap.set("n", "<leader>n", "<cmd>NnnPicker<CR>", { silent = true })
  end
}
