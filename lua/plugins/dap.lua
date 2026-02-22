return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    config = function()
      require "configs.dap"
    end,
  },
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    config = function()
      local dap_python = require "dap-python"
      local python_path = vim.fn.getenv "PYTHON_INTERPRETER"
      if python_path == vim.NIL or python_path == "" then
        python_path = vim.fn.getenv "UV_PYTHON"
      end
      if python_path == vim.NIL or python_path == "" then
        python_path = vim.fn.exepath "python3"
      end
      if python_path == "" then
        python_path = "python"
      end
      dap_python.setup(python_path)
      dap_python.test_runner = "pytest"
    end,
  },
}
