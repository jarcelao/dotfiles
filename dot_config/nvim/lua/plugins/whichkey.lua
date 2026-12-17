vim.pack.add { "https://github.com/folke/which-key.nvim" }

local wk = require "which-key"
wk.setup { preset = "helix", delay = 300 }
wk.add {
  { "<leader>b", group = "buffer" },
  { "<leader>f", group = "find" },
  { "<leader>g", group = "git" },
  { "<leader>gh", group = "hunks" },
  { "<leader>gt", group = "toggle" },
  { "<leader>q", group = "quit" },
  { "<leader>t", group = "terminal" },
  { "<leader>u", group = "ui" },
  { "<leader>w", group = "window/save" },
  { "<leader>x", group = "diagnostics/quickfix" },
}
