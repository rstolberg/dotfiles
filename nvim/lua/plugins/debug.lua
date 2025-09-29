
return {
   "mfussenegger/nvim-dap",
   dependencies = {
     "rcarriga/nvim-dap-ui",
     "theHamsta/nvim-dap-virtual-text",
   },
   config = function()
     local dap = require("dap")
     local dapui = require("dapui")

     dapui.setup()

     -- GDB Adapter
     dap.adapters.gdb = {
       type = "executable",
       command = "gdb",
       args = { "-i", "dap" }
     }

     -- C Configuration with GDB
     dap.configurations.c = {
       {
         name = "Launch with GDB",
         type = "gdb",
         request = "launch",
         program = function()
           return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
         end,
         cwd = "${workspaceFolder}",
         stopAtBeginningOfMainSubprogram = false,
       },
       {
         name = "Attach to process",
         type = "gdb",
         request = "attach",
         pid = function()
           return tonumber(vim.fn.input('Process ID: '))
         end,
         cwd = "${workspaceFolder}",
       },
     }

     -- Auto open/close UI
     dap.listeners.after.event_initialized["dapui_config"] = function()
       dapui.open()
     end
     dap.listeners.before.event_terminated["dapui_config"] = function()
       dapui.close()
     end
     
     -- Keymaps
     vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint)
     vim.keymap.set("n", "<leader>dc", dap.continue)
     vim.keymap.set("n", "<leader>di", dap.step_into)
     vim.keymap.set("n", "<leader>do", dap.step_over)
     vim.keymap.set("n", "<leader>dO", dap.step_out)
     vim.keymap.set("n", "<leader>du", dapui.toggle)
     vim.keymap.set("n", "<leader>dr", dap.repl.open)
   end,
 }
