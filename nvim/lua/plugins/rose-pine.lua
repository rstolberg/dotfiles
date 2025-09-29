return {
     "rose-pine/neovim",
     name = "rose-pine",
     config = function()
         require("rose-pine").setup({
             disable_background = true,  -- This keeps your terminal's background
             -- Alternative option:
             -- styles = {
             --      transparency = true,
             -- },
         })
         vim.cmd("colorscheme rose-pine")
     end
 }
