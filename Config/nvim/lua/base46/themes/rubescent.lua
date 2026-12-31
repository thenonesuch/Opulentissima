local M = {}

M.base_30 = {
  white = "#ffffff", darker_black = "#000000", black = "#000000",
  black2 = "#0a0000", one_bg = "#140000", one_bg2 = "#1f0000",
  one_bg3 = "#2e0000", grey = "#3d0a0a", grey_fg = "#7a2a2a",
  grey_fg2 = "#a33d3d", light_grey = "#c9a3a3", red = "#ff0000",
  baby_pink = "#ff6666", pink = "#ff3355", line = "#1f0000",
  green = "#ff4444", vibrant_green = "#ff0000", nord_blue = "#ff7777",
  blue = "#ff5555", yellow = "#ffaa00", sun = "#ff0000",
  purple = "#cc0033", dark_purple = "#990026", teal = "#ff8888",
  orange = "#ff5500", cyan = "#ff9999", statusline_bg = "#000000",
  lightbg = "#1f0000", pmenu_bg = "#ff0000", folder_bg = "#cc0000",
}

M.base_16 = {
  base00 = "#000000",
  base01 = "#0a0000",
  base02 = "#1f0000",
  base03 = "#7a2a2a",
  base04 = "#a33d3d",
  base05 = "#f2d9d9",
  base06 = "#ffffff",
  base07 = "#ffffff",
  base08 = "#ff0000",
  base09 = "#ff5500",
  base0A = "#ffaa00",
  base0B = "#ff4444",
  base0C = "#ff8888",
  base0D = "#ff6666",
  base0E = "#ff3355",
  base0F = "#cc0000",
}

M.type = "dark"
M = require("base46").override_theme(M, "rubescent")
return M
