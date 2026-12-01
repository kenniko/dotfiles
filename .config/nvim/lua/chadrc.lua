-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "everblush",
	transparency = true,
	hl_override = {
		Normal = { bg = "NONE" },
		NormalFloat = { bg = "NONE" },
		FloatBorder = { fg = "#a1cde1", bg = "NONE" },
		WinSeparator = { fg = "#41494e" },
		CursorLine = { bg = "#141b1e" },
		Visual = { bg = "#2c5869" },
		Pmenu = { bg = "#141b1e", fg = "#dee7ec" },
		PmenuSel = { bg = "#a1cde1", fg = "#164556" },
		TelescopeBorder = { fg = "#a1cde1", bg = "NONE" },
		TelescopePromptBorder = { fg = "#a1cde1", bg = "NONE" },
		NvimTreeWinSeparator = { fg = "#41494e", bg = "NONE" },
	},
  statusline = {
    theme = "vscode_colored",
    separator_style = "round",
  }
	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

-- M.nvdash = { load_on_startup = true }
M.ui = {
  theme = "everblush",
  statusline = {
    theme = "vscode_colored",
    separator_style = "round",
    tabufline = {
      lazyload = false
    }
  }
      -- tabufline = {
        --  lazyload = false
      --}
 }

return M
