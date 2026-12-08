-- Lualine theme for the Cockpit colorscheme. Section a lights up in the mode
-- color, then fades through ember (b) into the dark panel (c).
local c = require("cockpit.palette")

local function mode(color)
  return {
    a = { fg = c.bg0, bg = color, gui = "bold" },
    b = { fg = c.hi, bg = c.ember },
    c = { fg = c.dim, bg = c.bg1 },
  }
end

return {
  normal = mode(c.red),
  insert = mode(c.amber),
  visual = mode(c.rose),
  replace = mode(c.orange),
  command = mode(c.peach),
  terminal = mode(c.brass),
  inactive = {
    a = { fg = c.comment, bg = c.bg1 },
    b = { fg = c.comment, bg = c.bg1 },
    c = { fg = c.comment, bg = c.bg1 },
  },
}
