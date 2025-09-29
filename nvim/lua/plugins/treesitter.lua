
    -- In your plugins/treesitter.lua or init.lua
     return {
       {
         "nvim-treesitter/nvim-treesitter",
         build = ":TSUpdate",
         config = function()
           require("nvim-treesitter.configs").setup({
             ensure_installed = { "c", "lua", "vim", "javascript", "html", "r", "markdown", "rnoweb", "yaml"}, -- Add your desired languages
             sync_install = false,
             highlight = { enable = true },
             indent = { enable = true },
             -- Other configurations as needed
           })
         end,
       },
     }
 
