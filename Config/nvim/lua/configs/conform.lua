
local options = {
  formatters_by_ft = {
    lua        = { "stylua" },

    bash       = { "shfmt" },
    sh         = { "shfmt" },

    python     = { "black" },

    rust       = { "rustfmt" },

    c          = { "clang_format" },
    cpp        = { "clang_format" },

    asm        = { "asmfmt" },

    markdown   = { "prettier" },

    html       = { "prettier" },
    css        = { "prettier" },

    javascript = { "prettier" },
    typescript = { "prettier" },

    vue        = { "prettier" },
  },

  -- format_on_save = {
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}
return options
