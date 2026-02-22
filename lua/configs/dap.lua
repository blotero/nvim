local dap = require "dap"
local dapui = require "dapui"

dapui.setup {
  icons = { expanded = "▾", collapsed = "▸", current_frame = "▸" },
  mappings = {
    expand = { "<CR>", "<2-LeftMouse>" },
    open = "o",
    remove = "d",
    edit = "e",
    repl = "r",
    toggle = "t",
  },
  layouts = {
    {
      elements = {
        { id = "scopes", size = 0.25 },
        { id = "breakpoints", size = 0.25 },
        { id = "stacks", size = 0.25 },
        { id = "watches", size = 0.25 },
      },
      size = 40,
      position = "left",
    },
    {
      elements = {
        { id = "repl", size = 0.5 },
        { id = "console", size = 0.5 },
      },
      size = 10,
      position = "bottom",
    },
  },
  floating = {
    max_height = nil,
    max_width = nil,
    border = "single",
    mappings = {
      close = { "q", "<Esc>" },
    },
  },
}

require("nvim-dap-virtual-text").setup {
  enabled = true,
  enabled_commands = true,
  highlight_changed_variables = true,
  highlight_new_as_changed = false,
  show_stop_reason = true,
  commented = false,
  only_first_definition = true,
  all_references = false,
  filter_references_pattern = "<module",
  virt_text_pos = "eol",
  all_frames = false,
  virt_lines = false,
  virt_text_win_col = nil,
}

dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

dap.configurations.python = {
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS candidates tests",
    module = "pytest",
    args = {
      "-rP",
      "--cov=sifts_candidates",
      "--cov-config=.coveragerc",
      "--cov-report=html",
      "--cov-report=term",
      "--disable-socket",
      "--allow-unix-socket",
      "candidates/test",
    },
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS candidates - save-taxonomy",
    module = "sifts_candidates.cli",
    args = { "save-taxonomy" },
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS candidates - train",
    module = "sifts_candidates.cli",
    args = { "train" },
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS candidates - persist-model-version",
    module = "sifts_candidates.cli",
    args = { "persist-model", "typology" },
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS candidates - run-example",
    module = "sifts_candidates.cli",
    args = { "run-example" },
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS candidates - explore-dataset",
    module = "sifts_candidates.cli",
    args = { "explore-dataset", "typology" },
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS candidates - update-mappers",
    module = "sifts_candidates.cli",
    args = { "update-mappers" },
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS - run for test root",
    module = "sifts.cli.dev",
    args = function()
      return { "analysis", vim.fn.input "Path to sifts working directory: " }
    end,
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS - run from config",
    module = "sifts.cli.dev",
    args = function()
      return { "from_config", vim.fn.input "Path to sifts config file: " }
    end,
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: SIFTS - run summarization",
    module = "sifts.cli.dev",
    args = function()
      return { "summarize", vim.fn.input "Path to sifts working directory: " }
    end,
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: Current File",
    program = "${file}",
    console = "integratedTerminal",
    justMyCode = true,
  },
  {
    type = "python",
    request = "launch",
    name = "Python: Debug Tests",
    module = "pytest",
    args = function()
      return { vim.fn.expand "%:p", "-rP" }
    end,
    console = "integratedTerminal",
    justMyCode = true,
  },
}

local function get_python_path()
  local python_path = vim.fn.getenv "PYTHON_INTERPRETER"
  if python_path ~= vim.NIL and python_path ~= "" then
    return python_path
  end

  python_path = vim.fn.getenv "UV_PYTHON"
  if python_path ~= vim.NIL and python_path ~= "" then
    return python_path
  end

  python_path = vim.fn.exepath "python3"
  if python_path ~= "" then
    return python_path
  end

  return vim.fn.exepath "python"
end

dap.adapters.python = function(cb, config)
  if config.request == "attach" then
    local port = (config.connect or config).port
    local host = (config.connect or config).host or "127.0.0.1"
    cb {
      type = "server",
      port = assert(port, "`connect.port` is required for a python `attach` configuration"),
      host = host,
      options = {
        source_filetype = "python",
      },
    }
  else
    cb {
      type = "executable",
      command = get_python_path(),
      args = { "-m", "debugpy.adapter" },
      options = {
        source_filetype = "python",
      },
    }
  end
end
