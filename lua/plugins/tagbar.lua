-- vim.g.tagbar_ctags_bin = "/usr/local/bin/uctags" 

return {
  {
    "preservim/tagbar",
    cmd = "TagbarToggle", -- lazy load

    init = function()
      -- freebsd
      -- vim.g.tagbar_ctags_bin = "/usr/local/bin/uctags"
      -- ubuntu
      vim.g.tagbar_ctags_bin = "/usr/bin/ctags-universal"
    end,

    keys = {
      { "<F8>", "<cmd>TagbarToggle<CR>", desc = "Toggle Tagbar" },
    },

  },
}
