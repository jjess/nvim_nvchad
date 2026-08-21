vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)

-- ---------------------
-- 20260821 JES
-- CUSTOM CONFIGURATION
-- ---------------------

-- 20260806 JES
vim.opt.guifont="IBM Plex Mono:h11"

-- 20260820 JES
-- vim.opt.cursorline = true
vim.o.cursorlineopt = "both"

-- 20260818 JES
-- prueba para nvim con osc52
vim.g.clipboard = {
  name = "OSC52",
  copy = {
    ["+"] = function(lines, _)
      local text = table.concat(lines, "\n")
      local encoded = vim.fn.system("printf %s " .. vim.fn.shellescape(text) .. " | base64 -w0"):gsub("\n", "")
      io.stdout:write("\27]52;c;" .. encoded .. "\7")
    end,
    ["*"] = function(lines, _)
      local text = table.concat(lines, "\n")
      local encoded = vim.fn.system("printf %s " .. vim.fn.shellescape(text) .. " | base64 -w0"):gsub("\n", "")
      io.stdout:write("\27]52;c;" .. encoded .. "\7")
    end,
  },
  paste = {
    ["+"] = function()
      return vim.fn.getreg("+")
    end,
    ["*"] = function()
      return vim.fn.getreg("*")
    end,
  },
}
