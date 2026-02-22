require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- DAP debugging keybindings
map("n", "<F5>", function()
  require("dap").continue()
end, { desc = "Debug: Start/Continue" })

map("n", "<F10>", function()
  require("dap").step_over()
end, { desc = "Debug: Step Over" })

map("n", "<F11>", function()
  require("dap").step_into()
end, { desc = "Debug: Step Into" })

map("n", "<F12>", function()
  require("dap").step_out()
end, { desc = "Debug: Step Out" })

map("n", "<leader>Db", function()
  require("dap").toggle_breakpoint()
end, { desc = "Debug: Toggle Breakpoint" })

map("n", "<leader>DB", function()
  require("dap").set_breakpoint(vim.fn.input "Breakpoint condition: ")
end, { desc = "Debug: Set Conditional Breakpoint" })

map("n", "<leader>Dc", function()
  require("dap").continue()
end, { desc = "Debug: Start/Continue" })

map("n", "<leader>DC", function()
  require("dap").run_to_cursor()
end, { desc = "Debug: Run to Cursor" })

map("n", "<leader>Dg", function()
  require("dap").goto_()
end, { desc = "Debug: Go to Line (No Execute)" })

map("n", "<leader>Di", function()
  require("dap").step_into()
end, { desc = "Debug: Step Into" })

map("n", "<leader>Dj", function()
  require("dap").down()
end, { desc = "Debug: Down Stack Frame" })

map("n", "<leader>Dk", function()
  require("dap").up()
end, { desc = "Debug: Up Stack Frame" })

map("n", "<leader>Dl", function()
  require("dap").run_last()
end, { desc = "Debug: Run Last" })

map("n", "<leader>Do", function()
  require("dap").step_out()
end, { desc = "Debug: Step Out" })

map("n", "<leader>DO", function()
  require("dap").step_over()
end, { desc = "Debug: Step Over" })

map("n", "<leader>Dp", function()
  require("dap").pause()
end, { desc = "Debug: Pause" })

map("n", "<leader>Dr", function()
  require("dap").repl.toggle()
end, { desc = "Debug: Toggle REPL" })

map("n", "<leader>Ds", function()
  require("dap").session()
end, { desc = "Debug: Session" })

map("n", "<leader>Dt", function()
  require("dap").terminate()
end, { desc = "Debug: Terminate" })

map("n", "<leader>Du", function()
  require("dapui").toggle()
end, { desc = "Debug: Toggle UI" })

map("n", "<leader>Dw", function()
  require("dap.ui.widgets").hover()
end, { desc = "Debug: Widgets Hover" })

map("n", "<leader>De", function()
  require("dapui").eval()
end, { desc = "Debug: Eval Expression" })

map("v", "<leader>De", function()
  require("dapui").eval()
end, { desc = "Debug: Eval Selected Expression" })

-- Python-specific test debugging
map("n", "<leader>Dn", function()
  require("dap-python").test_method()
end, { desc = "Debug: Test Method" })

map("n", "<leader>Df", function()
  require("dap-python").test_class()
end, { desc = "Debug: Test Class" })

-- GitLab IDE Pipeline
map("n", "<leader>gp", function()
  require("gitlab-ide").open()
end, { desc = "GitLabIde: Open Pipeline" })

-- GitLab IDE View Merge Requests
map("n", "<leader>gmr", function()
  require("gitlab-ide").open_merge_requests()
end, { desc = "GitLabIde: Open MRs" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
