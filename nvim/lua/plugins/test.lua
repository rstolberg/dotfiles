 return {
   {
     "nvim-neotest/neotest",
     dependencies = {
       "nvim-neotest/nvim-nio",
       "nvim-lua/plenary.nvim",
       "antoinemadec/FixCursorHold.nvim",
       "nvim-treesitter/nvim-treesitter",
       
       -- Language-specific adapters (add what you need):
       "nvim-neotest/neotest-python",     -- Python
       "nvim-neotest/neotest-go",         -- Go
       "rouge8/neotest-rust",             -- Rust
       "nvim-neotest/neotest-jest",       -- JavaScript/TypeScript
       "olimorris/neotest-phpunit",       -- PHP
       "nvim-neotest/neotest-plenary",    -- Lua
     },
     config = function()
       require("neotest").setup({
         adapters = {
           -- Enable the adapters you need:
           require("neotest-python")({
             dap = { justMyCode = false },
           }),
           require("neotest-go"),
           require("neotest-rust"),
           require("neotest-jest")({
             jestCommand = "npm test --",
             env = { CI = true },
             cwd = function(path)
               return vim.fn.getcwd()
             end,
           }),
         },
       })
       
       -- Keymaps
       vim.keymap.set("n", "<leader>tt", function() require("neotest").run.run() end, { desc = "Run nearest test" })
       vim.keymap.set("n", "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, { desc = "Run file tests" })
       vim.keymap.set("n", "<leader>ts", function() require("neotest").summary.toggle() end, { desc = "Toggle test summary" })
       vim.keymap.set("n", "<leader>to", function() require("neotest").output.open({ enter = true }) end, { desc = "Show test output" })
     end,
   }
 }
 
