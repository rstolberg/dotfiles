return {
	"folke/tokyonight.nvim",
	lazy = false, -- make sure we load this during startup if it is your main colorscheme
	priority = 1000, -- make sure to load this before all the other start plugins
	config = function()
		require("tokyonight").setup({
			style = "night", -- or "storm", "moon", "day"
			transparent = false,
			terminal_colors = true,
			styles = {
				comments = { italic = true },
				keywords = { italic = true },
				functions = {},
				variables = {},
				sidebars = "dark", -- style for sidebars
				floats = "dark", -- style for floating windows
			},
			sidebars = { "qf", "help" },
			day_brightness = 0.3,
			hide_inactive_statusline = false,
			dim_inactive = false,
			lualine_bold = false,

			-- This is the key part for pitch black background
			on_colors = function(colors)
				colors.bg = "#000000" -- Set to pure black
				colors.bg_dark = "#000000"
				colors.bg_float = "#000000"
				colors.bg_popup = "#000000"
				colors.bg_sidebar = "#000000"
				colors.bg_statusline = "#000000"
			end,
		})

		-- Load the colorscheme
		vim.cmd("colorscheme tokyonight")
	end, 
}
