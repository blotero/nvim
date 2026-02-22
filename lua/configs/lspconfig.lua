-- Load NvChad's default LSP configuration
require("nvchad.configs.lspconfig").defaults()

-- Get Python interpreter from environment variable (set by Nix shell)
local python_path = vim.fn.getenv('PYTHON_INTERPRETER')

-- If PYTHON_INTERPRETER is not set, fall back to system python
if python_path == vim.NIL or python_path == '' then
  python_path = vim.fn.exepath('python3')
end

-- Configure basedpyright with custom settings
vim.lsp.config("basedpyright", {
  cmd = { "basedpyright-langserver", "--stdio" },
  settings = {
    basedpyright = {
      -- Using Ruff's import organizer
      disableOrganizeImports = true,
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
    python = {
      pythonPath = python_path,
    },
  },
  on_new_config = function(config, root_dir)
    -- Dynamically update Python path from environment when LSP starts
    local env_python = vim.fn.getenv('PYTHON_INTERPRETER')
    if env_python ~= vim.NIL and env_python ~= '' then
      config.settings.python.pythonPath = env_python
    end
  end,
})

-- Configure ruff LSP for linting diagnostics
vim.lsp.config("ruff", {
  cmd = { "ruff", "server", "--preview" },
  init_options = {
    settings = {
      -- Use your project's ruff.toml configuration
      configurationPreference = "filesystemFirst",
      -- Show fixes as code actions
      codeAction = {
        fixViolation = {
          enable = true,
        },
      },
    },
  },
})

-- Enable LSP servers
local servers = { "html", "cssls", "basedpyright", "ruff" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
