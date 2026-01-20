return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      -- Install parsers (new API)
      local parsers = { "c", "lua", "vim", "vimdoc", "javascript", "html", "r", "markdown", "rnoweb", "yaml" }
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        once = true,
        callback = function()
          local installed = require("nvim-treesitter.config").get_installed()
          for _, lang in ipairs(parsers) do
            if not vim.tbl_contains(installed, lang) then
              vim.cmd("TSInstall " .. lang)
            end
          end
        end,
      })
      -- Enable treesitter-based highlighting and indentation (built into neovim)
      vim.treesitter.start = vim.treesitter.start or function() end
    end,
  },
}
 
