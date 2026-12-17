vim.pack.add { "https://github.com/stevearc/oil.nvim" }

require("oil").setup {
  default_file_explorer = true,
  skip_confirm_for_simple_edits = true,
  view_options = { show_hidden = true },
  keymaps = { ["<C-h>"] = false, ["<C-l>"] = false, ["q"] = "actions.close" }, -- keep window nav
}
vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Parent directory (oil)" })
vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { desc = "File explorer (oil)" })
