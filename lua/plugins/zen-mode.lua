return {
     "folke/zen-mode.nvim",
     cmd = "ZenMode",
     opts = {
       window = {
         backdrop = 0.95,
         width = 80, -- adjust for comfortable reading width
         height = 1,
         options = {
           signcolumn = "no",
           number = false,
           relativenumber = false,
           cursorline = false,
           cursorcolumn = false,
           foldcolumn = "0",
           list = false,
         },
       },
       plugins = {
         options = {
           enabled = true,
           ruler = false,
           showcmd = false,
           laststatus = 0,
         },
         twilight = { enabled = true },
         gitsigns = { enabled = false },
         tmux = { enabled = false },
         kitty = {
           enabled = false,
           font = "+4",
         },
       },
     },
     keys = {
       { "<leader>z", "<cmd>ZenMode<cr>", desc = "Zen Mode" },
     },
   -- Better markdown rendering
   {
     "MeanderingProgrammer/render-markdown.nvim",
     opts = {
       heading = {
         enabled = true,
         sign = true,
         position = "overlay",
         icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
         signs = { "󰫎 " },
         width = "full",
         left_pad = 0,
         right_pad = 0,
         min_width = 0,
         border = true,
         border_prefix = true,
         above = "▄",
         below = "▀",
         backgrounds = {
           "RenderMarkdownH1Bg",
           "RenderMarkdownH2Bg",
           "RenderMarkdownH3Bg",
           "RenderMarkdownH4Bg",
           "RenderMarkdownH5Bg",
           "RenderMarkdownH6Bg",
         },
         foregrounds = {
           "RenderMarkdownH1",
           "RenderMarkdownH2",
           "RenderMarkdownH3",
           "RenderMarkdownH4",
           "RenderMarkdownH5",
           "RenderMarkdownH6",
         },
       },
       code = {
         enabled = true,
         sign = false,
         style = "full",
         position = "left",
         language_pad = 0,
         disable_background = { "diff" },
         width = "full",
         left_pad = 0,
         right_pad = 0,
         min_width = 0,
         border = "thin",
         above = "▄",
         below = "▀",
         highlight = "RenderMarkdownCode",
         highlight_inline = "RenderMarkdownCodeInline",
       },
       dash = {
         enabled = true,
         icon = "─",
         width = "full",
         highlight = "RenderMarkdownDash",
       },
       bullet = {
         enabled = true,
         icons = { "●", "○", "◆", "◇" },
         left_pad = 0,
         right_pad = 0,
         highlight = "RenderMarkdownBullet",
       },
       checkbox = {
         enabled = true,
         position = "inline",
         unchecked = {
           icon = "󰄱 ",
           highlight = "RenderMarkdownUnchecked",
         },
         checked = {
           icon = "󰱒 ",
           highlight = "RenderMarkdownChecked",
         },
         custom = {
           todo = { raw = "[-]", rendered = "󰥔 ", highlight = "RenderMarkdownTodo" },
         },
       },
       quote = {
         enabled = true,
         icon = "▎",
         repeat_linebreak = false,
         highlight = "RenderMarkdownQuote",
       },
       pipe_table = {
         enabled = true,
         preset = "none",
         style = "full",
         cell = "padded",
         padding = 1,
         min_width = 0,
         border = {
           "┌", "┬", "┐",
           "├", "┼", "┤",
           "└", "┴", "┘",
           "│", "─",
         },
         alignment_indicator = "━",
         head = "RenderMarkdownTableHead",
         row = "RenderMarkdownTableRow",
         filler = "RenderMarkdownTableFill",
       },
     },
     ft = { "markdown", "Avante" },
   },
   -- Auto-center content (like Obsidian's reader view)
   {
     "shortcuts/no-neck-pain.nvim",
     cmd = "NoNeckPain",
     opts = {
       width = 80,
       autocmds = {
         enableOnVimEnter = false,
         enableOnTabEnter = false,
         reloadOnColorSchemeChange = false,
         skipEnteringNoNeckPainBuffer = false,
       },
       mappings = {
         enabled = true,
         toggle = "<Leader>np",
         widthUp = "<Leader>n=",
         widthDown = "<Leader>n-",
         scratchPad = "<Leader>ns",
       },
     },
     keys = {
       { "<leader>np", "<cmd>NoNeckPain<cr>", desc = "Toggle Centered View" },
     },
   }
}
