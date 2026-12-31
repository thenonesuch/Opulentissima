require "nvchad.options"
local M = {}
-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
M.stbufnr = function()
  return vim.api.nvim_win_get_buf(vim.g.statusline_winid or 0)
end

-- add yours here!

local o = vim.o
o.cursorlineopt = "both" -- to enable cursorline!
o.background = "dark"
vim.opt.relativenumber = true
vim.opt.list = true
vim.opt.listchars = {
  eol = '↴',

}
_G.ThemeColors = {
  bg = "#101014", fg = "#d6d6cc", green = "#ade60b", purple = "#b06fe8",
  dark_purple = "#9a4fd6", yellow = "#e8d06a", teal = "#6fd6a8",
  grey = "#8a8a94", red = "#e05560", blue = "#7a7fe8",
}

local function apply_theme_colors()
  local ok, t = pcall(function() return require("base46").get_theme_tb("base_30") end)
  if ok and t then
    local C = _G.ThemeColors
    C.bg = t.black or C.bg
    C.fg = t.white or C.fg
    C.green = t.green or C.green
    C.purple = t.purple or t.dark_purple or C.purple
    C.dark_purple = t.dark_purple or t.purple or C.dark_purple
    C.yellow = t.yellow or t.sun or C.yellow
    C.teal = t.teal or t.cyan or t.green or C.teal
    C.grey = t.grey_fg or t.grey or C.grey
    C.red = t.red or C.red
    C.blue = t.blue or t.nord_blue or C.blue
  end
  local C = _G.ThemeColors
  local highlights = {
    Normal = { fg = C.fg, bg = C.bg },
    Separator = { fg = C.bg, bg = C.bg },
    Separator2 = { fg = C.bg, bg = C.bg },
    ModeText = { fg = C.green, bg = C.bg },
    PathText = { fg = C.purple, bg = C.bg },
    FileText = { fg = C.fg, bg = C.bg },
    FileType = { fg = C.dark_purple, bg = C.bg },
    BranchName = { fg = C.yellow, bg = C.bg },
    LineText = { fg = C.teal, bg = C.bg },
    ColumnText = { fg = C.teal, bg = C.bg },
    PercentageText = { fg = C.green, bg = C.bg },
    TotalLineText = { fg = C.grey, bg = C.bg },
    DiagnosticsText = { fg = C.red, bg = C.bg },
    LSPColor = { fg = C.blue, bg = C.bg },
    DiagError = { fg = C.red, bg = C.bg },
    DiagWarn = { fg = C.yellow, bg = C.bg },
    DiagInfo = { fg = C.blue, bg = C.bg },
    DiagHint = { fg = C.teal, bg = C.bg },
  }
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, { callback = apply_theme_colors })

_G.RecolorMode = function()
  local mode = vim.fn.mode()

local color_map = {
  n        = { fg = _G.ThemeColors.green, bg = _G.ThemeColors.bg }, -- Normal
  i        = { fg = _G.ThemeColors.blue, bg = _G.ThemeColors.bg }, -- Insert
  R        = { fg = _G.ThemeColors.red, bg = _G.ThemeColors.bg }, -- Replace
  v        = { fg = _G.ThemeColors.purple, bg = _G.ThemeColors.bg }, -- Visual
  V        = { fg = _G.ThemeColors.purple, bg = _G.ThemeColors.bg }, -- Visual Line
  ["\22"] = { fg = _G.ThemeColors.dark_purple, bg = _G.ThemeColors.bg }, -- Visual Block
  c        = { fg = _G.ThemeColors.yellow, bg = _G.ThemeColors.bg }, -- Command
  t        = { fg = _G.ThemeColors.teal, bg = _G.ThemeColors.bg }, -- Terminal
}


  local hl = color_map[mode]
  if hl then
    vim.api.nvim_set_hl(0, "ModeText", hl)
  end
  return ""
end

_G.wpm_status = function()
  local ok, wpmkita = pcall(require, "mywpm")
  if not ok then
    return "WPM: not ok"
  end

  local wpm = wpmkita.get_wpm()
  if type(wpm) == "number" and wpm > 0 then
    if wpm > 45 then
      return ("󰈸 : %.0f WPM"):format(wpm)
    else
      return ("󰌌 : %.0f WPM"):format(wpm)
    end
  else
    return "󰌌"
  end
end

_G.SetFiletype = function(filetype)
  return (filetype == nil or filetype == "") and "unknown" or filetype
end

_G.file = function()
  local icon = "󰈤"
  local path = vim.api.nvim_buf_get_name(M.stbufnr())
  local name = (path == "" and "Empty") or path:match "([^/\\]+)[/\\]*$"

  if name ~= "Empty" then
    local devicons_present, devicons = pcall(require, "nvim-web-devicons")

    if devicons_present then
      local ft_icon = devicons.get_icon(name)
      icon = (ft_icon ~= nil and ft_icon) or icon
    end
  end

  return " " .. icon .. " " .. name
end

_G.git = function()
  if not vim.b[M.stbufnr()].gitsigns_head or vim.b[M.stbufnr()].gitsigns_git_status then
    return " no repo"
  end

  local git_status = vim.b[M.stbufnr()].gitsigns_status_dict

  local added = (git_status.added and git_status.added ~= 0) and ("  " .. git_status.added) or ""
  local changed = (git_status.changed and git_status.changed ~= 0) and ("  " .. git_status.changed) or ""
  local removed = (git_status.removed and git_status.removed ~= 0) and ("  " .. git_status.removed) or ""
  local branch_name = " " .. git_status.head

  return " " .. branch_name .. added .. changed .. removed .. " "
end

_G.diagnostics_color = function()
  if not rawget(vim, "lsp") then
    return "%#DiagnosticsText#󰞇 %*"
  end

  local err = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.ERROR })
  local warn = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.WARN })
  local info = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.INFO })
  local hints = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.HINT })

  local parts = {}
  if err > 0 then
    table.insert(parts, "%#DiagError# " .. err .. " %*")
  end
  if warn > 0 then
    table.insert(parts, "%#DiagWarn# " .. warn .. " %*")
  end
  if info > 0 then
    table.insert(parts, "%#DiagInfo#󰋼 " .. info .. " %*")
  end
  if hints > 0 then
    table.insert(parts, "%#DiagHint#󰛩 " .. hints .. " %*")
  end

  if #parts == 0 then
    return "%#DiagnosticsText#󰞇 %*"
  else
    return table.concat(parts, "")
  end
end

_G.lsp = function()
  if rawget(vim, "lsp") then
    for _, client in ipairs(vim.lsp.get_clients()) do
      if client.attached_buffers[M.stbufnr()] then
        return (vim.o.columns > 100 and "   LSP ~ " .. client.name .. " ") or "   LSP "
      end
    end
  end

  return ""
end

_G.HandleColumnGap = function()
  local col = vim.fn.col(".")
  return col > 9 and " " or " "
end

vim.opt.statusline = table.concat({
  "%{%v:lua.RecolorMode()%}",

  "%#Separator#    ",
  "%#ModeText#",
  "%#Separator#    ",

  "%#PathText#%{expand('%:p:h:t')}",
  "%#Separator#    ",
  "%{%v:lua.diagnostics_color()%}",
  "%#Separator#    ",

  "%=",

 "%=",
"%#Separator#  ",
"%#FileType#%{v:lua.file()}",
"%#Separator#  ",

"%#Separator#  ",
"%#TotalLineText#%{v:lua.wpm_status()}",
"%#Separator#  ",

"%#Separator#  ",
"%#BranchName#%{v:lua.git()}",
"%#Separator#  ",

"%#Separator#  ",
"%#LSPColor#%{v:lua.lsp()}",
"%#Separator#  ",
"%#BranchName#%{v:lua.HandleColumnGap()}",
"%#ColumnText#%2c",

"%#Separator2#  ",
"%#Separator#  ",
"%#PercentageText#%p%%",
"%#Separator#  ",
"%#Separator2#  ",
"%#Separator#  ",
"%#TotalLineText#%L",
"%#Separator#  ",
})

-- watcher: reload theme kalo chadrc berubah dari luar (switch.sh)
local chadrc_path = vim.fn.stdpath("config") .. "/lua/chadrc.lua"
local watcher = vim.uv.new_fs_event()
local function reload_from_chadrc()
  for line in io.lines(chadrc_path) do
    local theme = line:match('theme%s*=%s*"([%w_]+)"')
    if theme and theme ~= "minimal" then
      if require("nvconfig").base46.theme ~= theme then
        require("nvconfig").base46.theme = theme
        require("base46").load_all_highlights()
        vim.cmd("doautocmd ColorScheme")
      end
      break
    end
  end
end
watcher:start(vim.fn.stdpath("config") .. "/lua", {}, vim.schedule_wrap(function(_, filename)
  if filename == "chadrc.lua" then
    vim.defer_fn(reload_from_chadrc, 100)
  end
end))
