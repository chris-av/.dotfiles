vim.cmd("hi clear")
vim.o.background = "light"
vim.g.colors_name = "paper"

local paper = require("_themes.paper")
local highlight_groups = paper.highlight_groups

local function set_hl(hl_group, highlights)
  vim.api.nvim_set_hl(0, hl_group, highlights)
end

for group, val in pairs(highlight_groups) do
  set_hl(group, val)
end
