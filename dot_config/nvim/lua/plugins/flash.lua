vim.pack.add { "https://github.com/folke/flash.nvim" }

require("flash").setup { modes = { char = { jump_labels = true } } }
vim.keymap.set({ "n", "x", "o" }, "s", function() require("flash").jump() end, { desc = "Flash jump" })
vim.keymap.set({ "n", "x", "o" }, "S", function() require("flash").treesitter() end, { desc = "Flash treesitter" })
vim.keymap.set("o", "r", function() require("flash").remote() end, { desc = "Remote flash" })
