return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  {
    "andweeb/presence.nvim",
    config = function ()
    require "configs.presence"
    end
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "wakatime/vim-wakatime",
    lazy = false,
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    ---@module "ibl"
    ---@type ibl.config
    opts = {},
    enabled = false,
  },


  {
    "nvchad/minty",
    lazy = true,
    config = function()
      require "configs.minty"
    end,
  },

  { "nvchad/showkeys", cmd = "ShowkeysToggle", opts = { position = "top-center" } },

  {
    "nvzone/typr",
    dependencies = "nvzone/volt",
    opts = {},
    cmd = { "Typr", "TyprStats" },
  },

  {
    "shellRaining/hlchunk.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require "configs.chunk"
    end,
  },

  {
    "nvzone/timerly",
    dependencies = "nvzone/volt",
    cmd = "TimerlyToggle",
    opts = {},
  },

  {
    "nvzone/floaterm",
    dependencies = "nvzone/volt",
    opts = {},
    cmd = "FloatermToggle",
  },

  { "Civitasv/cmake-tools.nvim", opts = {} },

  {
    "slowy07/mywpm.nvim",
    event = "VeryLazy",
    config = function()
      require "configs.mywpm"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
  },

  {
    "gisketch/triforce.nvim",
    dependencies = {
      "nvzone/volt",
    },
    config = function()
      require "configs.triforce"
    end,
  },

  -- trouble nvim
  {
    "folke/trouble.nvim",
    opts = {},
    lazy = false,
    cmd = "Trouble",
  },

  {
    "OXY2DEV/markview.nvim",
    lazy = false,
  },
{
  "rcarriga/nvim-notify",
  opts = {
    background_colour = "#000000",
    fps = 60,
    timeout = 3000,
    max_width = 80,
    max_height = 20,
    render = "wrapped-default",
    stages = "fade",

    icons = {
      ERROR = "",
      WARN  = "",
      INFO  = "",
      DEBUG = "",
      TRACE = "✎",
    },

    on_open = function(win)
      vim.api.nvim_set_hl(0, "NotifyBackground", { bg = "#000000" })

      vim.api.nvim_win_set_option(win, "winblend", 0)
    end,
  },

  config = function(_, opts)
    local notify = require("notify")
    notify.setup(opts)

    vim.notify = notify
  end,
},

{
  "folke/noice.nvim",
  event = "VeryLazy",

  dependencies = {
    "MunifTanjim/nui.nvim",
    "rcarriga/nvim-notify",
  },

  opts = {
    notify = {
      enabled = true,
      view = "notify",
    },

    messages = {
      enabled = true,
    },

    popupmenu = {
      enabled = true,
    },

    cmdline = {
      enabled = true,
      view = "cmdline_popup",
    },

    lsp = {
      progress = { enabled = true },
      hover = { enabled = true },
      signature = { enabled = true },
      message = { enabled = true },
    },

    presets = {
      bottom_search = true,
      command_palette = true,
      long_message_to_split = true,
      lsp_doc_border = true,
    },
  },
},



  {
    "rcarriga/nvim-notify",
    lazy = true,
    opts = {
      stages = "fade",
      timeout = 3000,
      max_width = 80,
      max_height = 20,
      render = "wrapped-compact",
      background_colour = "#101010",
      fps = 100,
      top_down = false,
    },
  },

  {
    "karb94/neoscroll.nvim",
    event = "WinScrolled",
    opts = {
      easing = "circular",
      duration_multiplier = 1.4,
      hide_cursor = false,
      stop_eof = true,
      respect_scrolloff = true,
      cursor_scrolls_alone = true,
    },
  },

{
  "RRethy/vim-illuminate",
  event = "VeryLazy",
  config = function()
    require("illuminate").configure({
      delay = 150,
      large_file_cutoff = 5000,
      large_file_overrides = {
        providers = { "lsp" },
      },
    })
  end,
},

  {
    "Bekaboo/dropbar.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-telescope/telescope-fzf-native.nvim",
    },
    opts = {},
  },

  {
    "hedyhli/outline.nvim",
    cmd = "Outline",
    keys = {
      { "<leader>o", "<cmd>Outline<CR>", desc = "Toggle Outline" },
    },
    opts = {
      outline_window = {
        position = "right",
        width = 30,
        auto_close = false,
        show_numbers = false,
        show_relative_numbers = false,
      },

      symbol_folding = {
        autofold_depth = 1,
        auto_unfold = {
          hovered = true,
        },
      },

      preview_window = {
        auto_preview = false,
      },
    },
  },

{
  "3rd/image.nvim",
  config = function()
    require("image").setup({
      backend = "kitty",
      processor = "magick_cli",
    })
  end,
},


}
