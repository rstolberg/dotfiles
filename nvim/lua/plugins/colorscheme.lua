
-- ~/.config/nvim/lua/plugins/colorscheme.lua
---type@ vim
return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "moon",
      })
      vim.cmd([[colorscheme tokyonight]])
    end,
  },
}
