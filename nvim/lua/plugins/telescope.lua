return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    cmd = "Telescope",
	keys = {
		{ "<C-p>", "<cmd>Telescope find_files theme=ivy<cr>", desc = "Find Files" },
		{ "<C-S-P>", "<cmd>Telescope find_files cwd=~ hidden=false theme=ivy<cr>", desc = "Find Files" },
        { "<C-M-P>", "<cmd>Telescope find_files cwd=~/.config theme=ivy<cr>", desc = "Find Config Files" },
        --{ "<C-M-p>", "<cmd>Telescope live_grep<cr>", desc = "Live Grep" },
		{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
		{
			"<leader>fm",  -- or whatever key combo you prefer
			function()
				require("telescope.builtin").find_files({
					cwd = vim.fn.expand("~/Documents/Main"),
					prompt_title = "Main Documents"
				})
			end,
			desc = "Find files in ~/Documents/Main"
		},
		-- For live grep (search file contents) in that directory
		{
			"<leader>FM",
			function()
				require("telescope.builtin").live_grep({
					cwd = vim.fn.expand("~/Documents/Main"),
					prompt_title = "Grep Main Documents"
				})
			end,
			desc = "Grep in ~/Documents/Main"
		}
    },
    init = function()  -- Use init instead of config
      -- This runs before the plugin is loaded
      vim.api.nvim_create_autocmd("VimEnter", {
        group = vim.api.nvim_create_augroup("telescope_startup", { clear = true }),
        callback = function()
          -- Only run if no files were passed and not in a git diff
          if vim.fn.argc() == 0 and not vim.diff then
            vim.cmd("Telescope find_files")
          end
        end,
        once = true,
      })
    end,
    config = function()
      require("telescope").setup({
		  defaults = {
			  mappings = {
				  i = {
					  ["<C-j>"] = "move_selection_next",
					  ["<C-k>"] = "move_selection_previous",
				  },
			  },
		  },
	  })
	  require('telescope').setup({
		  defaults = {
			  -- borderchars = { " ", " ", " ", " ", " ", " ", " ", " " },
			  -- -- or alternatively:
			  -- -- borderchars = { "", "", "", "", "", "", "", "" },
			  -- border = true,
              -- promptnormal = false,
			  -- winblend = 0,
              -- layout_strategy = "horizontal"
		  }
	  })
  end,
  },
}
