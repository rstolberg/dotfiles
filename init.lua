-- Load options first (includes mapleader which must be set before lazy)
require("config.options")

-- Bootstrap lazy.nvim and plugins
require("config.lazy")

-- Load keymaps after plugins
require("config.keymaps")
