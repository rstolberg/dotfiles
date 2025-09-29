
return {
   "folke/flash.nvim",
   event = "VeryLazy",
   opts = {
     modes = {
       char = { enabled = true },
       search = { enabled = true },
       jump = { enabled = false }, -- disable override
     },
   },
 }
