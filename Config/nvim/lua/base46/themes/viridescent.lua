local M = {}

M.base_30 = {
  white = "#ffffff", darker_black = "#050508", black = "#0c0c12",
  black2 = "#12121a", one_bg = "#181824", one_bg2 = "#222233",
  one_bg3 = "#2e2e44", grey = "#3a3a52", grey_fg = "#6a6a8a",
  grey_fg2 = "#9a9ab2", light_grey = "#c2c2d6", red = "#ff004c",
  baby_pink = "#ff5c8a", pink = "#ff00e5", line = "#222233",
  green = "#39ff14", vibrant_green = "#ade60b", nord_blue = "#00d4ff",
  blue = "#2979ff", yellow = "#ffee00", sun = "#ffaa00",
  purple = "#a100ff", dark_purple = "#6a00ff", teal = "#00ffcc",
  orange = "#ff6d00", cyan = "#00e5ff", statusline_bg = "#0c0c12",
  lightbg = "#222233", pmenu_bg = "#ade60b", folder_bg = "#ff00e5",
}

M.base_16 = {
  base00 = "#0c0c12",
  base01 = "#12121a",
  base02 = "#2a1a4a",
  base03 = "#6a6a8a",
  base04 = "#9a9ab2",
  base05 = "#f0f0ff",
  base06 = "#ffffff",
  base07 = "#ffffff",
  base08 = "#ff004c",
  base09 = "#ff6d00",
  base0A = "#ffee00",
  base0B = "#ade60b",
  base0C = "#00ffcc",
  base0D = "#00d4ff",
  base0E = "#ff00e5",
  base0F = "#a100ff",
}

M.type = "dark"
M = require("base46").override_theme(M, "viridescent")
return M
