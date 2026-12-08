-- Cockpit: dark red instrument-panel palette.
-- The same hex values are used in ghostty/config, tmux/tmux.conf,
-- starship.toml, sketchybar and claude/statusline.sh. Change them together.
local M = {
  -- Panel surfaces, darkest first
  bg0 = "#0c0505",
  bg1 = "#140808", -- status bars, floats
  bg2 = "#1e0b0b",
  bg3 = "#2c0f0e", -- selection, current item
  bg4 = "#3d1513",
  line = "#521b17", -- borders, guides
  comment = "#8a3a2f",

  -- Backlit text
  dim = "#b0594a",
  fg = "#e8907a",
  fg2 = "#f2ab94",
  hi = "#ffc8b4",

  -- Indicator reds, brightest first (also the status line gradient)
  alarm = "#ff3d2e",
  key = "#e84a36",
  red = "#d6281c",
  crimson = "#9c1612",
  ember = "#5a0e0b",

  -- Warm accents
  orange = "#ff6b2b",
  amber = "#ffa23a",
  brass = "#d4a45c",
  peach = "#ffb48c",
  rose = "#f06a8a",
}

-- Gradient glyphs for status lines, drawn in the lit color over the dark one.
-- `fade` goes from lit to dark (left to right), `rise` from dark to lit.
M.glyphs = {
  long = { fade = "▓▓▒▒░░░░", rise = "░░░░▒▒▓▓" },
  short = { fade = "▓▒░", rise = "░▒▓" },
}
M.gradient = M.glyphs.long

return M
