local M = {}

M.base_30 = {
  white = "#dadada", darker_black = "#0d1113", black = "#141b1e",
  black2 = "#1a2226", one_bg = "#1e272c", one_bg2 = "#232a2d",
  one_bg3 = "#2d3437", grey = "#3b4245", grey_fg = "#6d7a7e",
  grey_fg2 = "#8a979c", light_grey = "#b3b9b8", red = "#e57474",
  baby_pink = "#ef7e7e", pink = "#e5a3b8", line = "#232a2d",
  green = "#8ccf7e", vibrant_green = "#96d988", nord_blue = "#67b0e8",
  blue = "#67b0e8", yellow = "#e5c76b", sun = "#e5c76b",
  purple = "#c47fd5", dark_purple = "#a56bb5", teal = "#6cbfbf",
  orange = "#e5a36b", cyan = "#6cbfbf", statusline_bg = "#141b1e",
  lightbg = "#232a2d", pmenu_bg = "#8ccf7e", folder_bg = "#67b0e8",
}

M.base_16 = {
  base00 = "#141b1e",
  base01 = "#1a2226",
  base02 = "#232a2d",
  base03 = "#6d7a7e",
  base04 = "#8a979c",
  base05 = "#dadada",
  base06 = "#e8e8e8",
  base07 = "#ffffff",
  base08 = "#e57474",
  base09 = "#e5a36b",
  base0A = "#e5c76b",
  base0B = "#8ccf7e",
  base0C = "#6cbfbf",
  base0D = "#67b0e8",
  base0E = "#c47fd5",
  base0F = "#e5a3b8",
}

M.type = "dark"
M = require("base46").override_theme(M, "everblush")
return M
