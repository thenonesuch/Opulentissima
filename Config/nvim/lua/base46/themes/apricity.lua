local M = {}

M.base_30 = {
  white = "#f0e0cc", darker_black = "#080706", black = "#100d0b",
  black2 = "#171310", one_bg = "#1e1915", one_bg2 = "#29211b",
  one_bg3 = "#362b23", grey = "#45372c", grey_fg = "#7a6552",
  grey_fg2 = "#9c846c", light_grey = "#bfa68c", red = "#e06c50",
  baby_pink = "#e8a08a", pink = "#d18a94", line = "#29211b",
  green = "#a3b86b", vibrant_green = "#c2d97a", nord_blue = "#8ab5b0",
  blue = "#7d9cbd", yellow = "#e8c476", sun = "#d9a441",
  purple = "#b58ab8", dark_purple = "#8a6a8f", teal = "#8fc1a5",
  orange = "#e89a4c", cyan = "#9cc9bd", statusline_bg = "#100d0b",
  lightbg = "#29211b", pmenu_bg = "#d9a441", folder_bg = "#c08a52",
}

M.base_16 = {
  base00 = "#100d0b",
  base01 = "#171310",
  base02 = "#29211b",
  base03 = "#7a6552",
  base04 = "#9c846c",
  base05 = "#e6d3b8",
  base06 = "#f0e0cc",
  base07 = "#fff3e0",
  base08 = "#e06c50",
  base09 = "#e89a4c",
  base0A = "#e8c476",
  base0B = "#c2d97a",
  base0C = "#9cc9bd",
  base0D = "#8ab5b0",
  base0E = "#d18a94",
  base0F = "#c08a52",
}

M.type = "dark"
M = require("base46").override_theme(M, "apricity")
return M
