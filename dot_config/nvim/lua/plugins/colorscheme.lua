vim.pack.add { "https://github.com/catppuccin/nvim" }

require("catppuccin").setup {
  flavour = "macchiato",
  integrations = { fzf = true, gitsigns = true, flash = true, mini = { enabled = true }, which_key = true, treesitter = true },
}
vim.cmd.colorscheme "catppuccin"
