vim.pack.add { "https://github.com/lewis6991/gitsigns.nvim" }

require("gitsigns").setup {
  on_attach = function(buf)
    local gs = require "gitsigns"
    local map = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc }) end
    map("n", "]h", function() if vim.wo.diff then vim.cmd.normal { "]c", bang = true } else gs.nav_hunk "next" end end, "Next hunk")
    map("n", "[h", function() if vim.wo.diff then vim.cmd.normal { "[c", bang = true } else gs.nav_hunk "prev" end end, "Prev hunk")
    map({ "n", "x" }, "<leader>ghs", gs.stage_hunk, "Stage hunk")
    map({ "n", "x" }, "<leader>ghr", gs.reset_hunk, "Reset hunk")
    map("n", "<leader>ghS", gs.stage_buffer, "Stage buffer")
    map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo stage hunk")
    map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview hunk")
    map("n", "<leader>ghb", function() gs.blame_line { full = true } end, "Blame line")
    map("n", "<leader>gB", gs.blame, "Blame buffer")
    map("n", "<leader>ghd", gs.diffthis, "Diff against index")
    map("n", "<leader>gtb", gs.toggle_current_line_blame, "Toggle line blame")
    map({ "o", "x" }, "ih", gs.select_hunk, "Hunk")
  end,
}
