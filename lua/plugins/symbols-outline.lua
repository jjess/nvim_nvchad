return {
  -- Symbols-outline - Code outline sidebar
  {
    "simrat39/symbols-outline.nvim",
    cmd = "SymbolsOutline",
    keys = {
      { "<leader>so", "<cmd>SymbolsOutline<cr>", desc = "Symbols Outline" },
    },
    opts = {
      highlight_hovered_item = true,
      show_guides = true,
    },
  },
 
}
