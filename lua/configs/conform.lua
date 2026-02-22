local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = {
      "ruff_format", -- Runs the `ruff format` CLI command
      "ruff_fix", -- Optionally, runs `ruff check --fix` for lint fixes
    },
    nix = { "nixfmt" },
    terraform = { "terraform_fmt" },
    ["terraform-vars"] = { "terraform_fmt" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  formatters = {
    shfmt = {
      prepend_args = { "-bn", "-ci", "-i", "2", "-s", "-sr" },
    },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
