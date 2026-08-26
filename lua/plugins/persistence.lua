return {
	{
	  "folke/persistence.nvim",
	  event = "BufReadPre", -- this will only start session saving when an actual file was opened
	  opts = {
	    -- add any custom options here
	  },
  -- https://jiteshcodes.com/vim_stuff/walkthrough-of-my-neovim-config/
  config = function()
    require("persistence").setup {
      dir = vim.fn.expand(vim.fn.stdpath "state" .. "/sessions/"),
      options = { "buffers", "curdir", "tabpages", "winsize" },
    }
  end,
	}
}
