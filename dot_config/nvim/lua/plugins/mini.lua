vim.pack.add { "https://github.com/nvim-mini/mini.nvim" }

require("mini.ai").setup { n_lines = 500 }
require("mini.surround").setup()
require("mini.pairs").setup()
require("mini.comment").setup()
require("mini.bracketed").setup()
require("mini.move").setup()
require("mini.splitjoin").setup()
require("mini.trailspace").setup()
require("mini.icons").setup()
require("mini.statusline").setup { use_icons = true }

local ts = require "mini.trailspace"
vim.keymap.set("n", "<leader>cw", ts.trim, { desc = "Trim trailing whitespace" })
