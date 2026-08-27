-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "tokyonight",

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

M.nvdash = { 
    load_on_startup = true ,
    buttons = {
      { txt = "   Find File", keys = "Spc f f", cmd = "Telescope find_files" },
      { txt = "   Recent Files", keys = "Spc f o", cmd = "Telescope oldfiles" },
      { txt = "   Find Word", keys = "Spc f w", cmd = "Telescope live_grep" },
      { txt = "   Restore Session", keys = "Spc q s", cmd = "lua require('persistence').load()" },
      { txt = "   Mappings", keys = "Spc c h", cmd = "NvCheatsheet" },

      { txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
    },

}

M.ui = {
      tabufline = {
         lazyload = false
     }
}

return M
