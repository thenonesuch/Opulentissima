

-- ============================================================
-- lua/configs/lsp.lua
-- NvChad + Neovim Native LSP
-- Neovim 0.11.3+
-- ============================================================

if vim.fn.has("nvim-0.11.3") == 0 then
  vim.notify("Requires Neovim 0.11.3+", vim.log.levels.ERROR)
  return
end

dofile(vim.g.base46_cache .. "lsp")
require("nvchad.configs.lspconfig").defaults()

-- ============================================================
-- DIAGNOSTICS
-- ============================================================

vim.diagnostic.config({
  virtual_text = false,
  underline = true,
  signs = true,
  update_in_insert = false,
  severity_sort = true,

  float = {
    border = "rounded",
    source = "if_many",
  },
})

-- ============================================================
-- FILETYPE DETECTION
-- ============================================================

vim.filetype.add({
  extension = {
    asm = "asm",
    s = "asm",
  },

  pattern = {
    [".*%.S"] = "asm",
  },

  filename = {
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },
})

-- ============================================================
-- 01. LOW LEVEL / SYSTEM PROGRAMMING
-- ============================================================

-- Assembly: NASM / GAS / MASM / FASM
vim.lsp.config("asm_lsp", {
  cmd = { "asm-lsp" },

  filetypes = {
    "asm",
    "vmasm",
  },

  root_markers = {
    ".asm-lsp.toml",
    ".git",
  },
})

-- C / C++
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
    "--fallback-style=llvm",
    "--header-insertion=iwyu",
  },

  init_options = {
    usePlaceholders = true,
    completeUnimported = true,
    clangdFileStatus = true,
  },

  root_markers = {
    "compile_commands.json",
    "compile_flags.txt",
    ".clangd",
    "CMakeLists.txt",
    "Makefile",
    ".git",
  },
})

-- Rust
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        allFeatures = false,

        buildScripts = {
          enable = true,
        },
      },

      procMacro = {
        enable = true,
      },

      check = {
        command = "clippy",
      },

      imports = {
        granularity = {
          group = "module",
        },

        prefix = "self",
      },

      completion = {
        autoimport = {
          enable = true,
        },
      },
    },
  },
})

-- Go
vim.lsp.config("gopls", {
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
      usePlaceholders = true,
      completeUnimported = true,

      analyses = {
        unusedparams = true,
        shadow = true,
      },
    },
  },
})

-- ============================================================
-- 02. SCRIPTING / GENERAL PURPOSE
-- ============================================================

-- Lua / Neovim
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",

        path = {
          "lua/?.lua",
          "lua/?/init.lua",
        },
      },

      diagnostics = {
        globals = {
          "vim",
        },

        disable = {
          "missing-fields",
        },
      },

      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
        preloadFileSize = 10000,
      },

      telemetry = {
        enable = false,
      },

      format = {
        enable = false,
      },

      completion = {
        callSnippet = "Replace",
      },
    },
  },
})

-- Python / Type Checking
vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        diagnosticMode = "openFilesOnly",
        autoImportCompletions = true,
      },
    },
  },
})

-- Python / Linting
vim.lsp.config("ruff", {
  init_options = {
    settings = {
      logLevel = "error",
    },
  },
})

-- Give hover responsibility to BasedPyright instead of Ruff.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("RuffLspConfig", {
    clear = true,
  }),

  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end
  end,
})

-- Shell / Bash / Zsh
vim.lsp.config("bashls", {
  filetypes = {
    "bash",
    "sh",
    "zsh",
  },

  settings = {
    bashIde = {
      globPattern = "*@(.sh|.inc|.bash|.command)",
    },
  },
})

-- Haskell
-- Uses nvim-lspconfig defaults.

-- Ada / SPARK
vim.lsp.config("ada_ls", {
  cmd = {
    "ada_language_server",
  },

  filetypes = {
    "ada",
  },

  settings = {
    ada = {
      projectFile = "project.gpr",
    },
  },
})

-- ============================================================
-- 03. FULLSTACK / FRONTEND
-- ============================================================

-- JavaScript / TypeScript / React
vim.lsp.config("vtsls", {
  init_options = {
    hostInfo = "neovim",
  },

  settings = {
    vtsls = {
      autoUseWorkspaceTsdk = true,
    },

    typescript = {
      preferences = {
        importModuleSpecifier = "relative",
      },

      suggest = {
        completeFunctionCalls = true,
      },
    },

    javascript = {
      suggest = {
        completeFunctionCalls = true,
      },
    },
  },
})

-- ESLint
vim.lsp.config("eslint", {
  settings = {
    workingDirectories = {
      mode = "auto",
    },

    codeAction = {
      disableRuleComment = {
        enable = true,
      },

      showDocumentation = {
        enable = true,
      },
    },
  },
})

-- HTML
vim.lsp.config("html", {
  filetypes = {
    "html",
    "htmldjango",
  },

  init_options = {
    provideFormatter = false,
  },
})

-- CSS / SCSS / LESS
vim.lsp.config("cssls", {
  settings = {
    css = {
      validate = true,
    },

    scss = {
      validate = true,
    },

    less = {
      validate = true,
    },
  },
})

-- Tailwind CSS
vim.lsp.config("tailwindcss", {
  settings = {
    tailwindCSS = {
      validate = "always",

      classAttributes = {
        "class",
        "className",
        "ngClass",
      },
    },
  },
})

-- ============================================================
-- 04. DATA / CONFIGURATION LANGUAGES
-- ============================================================

-- JSON / JSONC
vim.lsp.config("jsonls", {
  settings = {
    json = {
      validate = {
        enable = true,
      },

      format = {
        enable = true,
      },
    },
  },
})

-- YAML
vim.lsp.config("yamlls", {
  settings = {
    yaml = {
      validate = true,
      hover = true,
      completion = true,

      format = {
        enable = true,
      },

      schemaStore = {
        enable = true,
      },
    },
  },
})

-- TOML
vim.lsp.config("taplo", {
  settings = {
    evenBetterToml = {
      schema = {
        enabled = true,
      },

      formatter = {
        alignEntries = true,
        alignComments = true,
      },
    },
  },
})

-- Markdown
vim.lsp.config("marksman", {
  filetypes = {
    "markdown",
  },

  root_markers = {
    ".marksman.toml",
    ".git",
  },
})

-- ============================================================
-- 05. DATABASE / BACKEND / DEVOPS
-- ============================================================

-- PostgreSQL / SQL
vim.lsp.config("postgres_lsp", {
  cmd = {
    "postgres-language-server",
    "lsp-proxy",
  },

  filetypes = {
    "sql",
  },

  root_markers = {
    "postgres-language-server.jsonc",
  },
})

-- Dockerfile
vim.lsp.config("dockerls", {
  settings = {
    docker = {
      languageserver = {
        formatter = {
          ignoreMultilineInstructions = true,
        },
      },
    },
  },
})

-- Docker Compose
-- Uses nvim-lspconfig defaults.

-- ============================================================
-- ENABLE SERVERS
-- ============================================================

vim.lsp.enable({

  -- System / Low Level
  "asm_lsp",
  "clangd",
  "rust_analyzer",

  -- Scripting / General
  "lua_ls",
  "basedpyright",
  "ruff",
  "bashls",
  "gopls",
  "ada_ls",

  -- Fullstack
  "vtsls",
  "eslint",
  "html",
  "cssls",
  "tailwindcss",

  -- Data / Configuration
  "jsonls",
  "yamlls",
  "taplo",
  "marksman",

  -- Backend / DevOps
  "postgres_lsp",
  "dockerls",
  "docker_compose_language_service",

})
