return {
  {
    "jellydn/quick-code-runner.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      debug = true,
    },
    cmd = { "QuickCodeRunner", "QuickCodePad" },
    keys = {
      {
        "<C-Enter>",
        ":QuickCodeRunner<CR>",
        desc = "Quick Code Runner",
        mode = "v", -- Ensure 'mode' is within the key mapping table
      },
      {
        "<C-S-Enter>",
        ":QuickCodePad<CR>",
        desc = "Quick Code Pad",
      },
    },
  },
  {
  "epwalsh/obsidian.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  },
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        opts = {}, -- optional, add configuration here if needed
    },
}
