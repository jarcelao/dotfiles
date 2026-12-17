vim.pack.add { "https://github.com/nvim-mini/mini.nvim" }

require("mini.ai").setup { n_lines = 500 }
require("mini.surround").setup() -- gsa / gsd / gsr
require("mini.pairs").setup()
require("mini.comment").setup() -- gc / gcc
require("mini.bracketed").setup()
require("mini.move").setup() -- <A-hjkl> in visual mode; normal-mode line moves live in keymaps.lua
require("mini.splitjoin").setup() -- gS
require("mini.trailspace").setup()
require("mini.icons").setup()
require("mini.statusline").setup { use_icons = true }

local ts = require "mini.trailspace"
vim.keymap.set("n", "<leader>cw", ts.trim, { desc = "Trim trailing whitespace" })
