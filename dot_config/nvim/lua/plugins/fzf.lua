vim.pack.add { "https://github.com/ibhagwan/fzf-lua" }

local fzf = require "fzf-lua"
fzf.setup { "default-title", winopts = { preview = { layout = "flex" } } }
fzf.register_ui_select()

local map = function(lhs, cmd, desc) vim.keymap.set("n", lhs, function() fzf[cmd]() end, { desc = desc }) end
map("<leader><space>", "files", "Files")
map("<leader>ff", "files", "Files")
map("<leader>fr", "oldfiles", "Recent files")
map("<leader>fb", "buffers", "Buffers")
map("<leader>/", "live_grep", "Grep")
map("<leader>fg", "live_grep", "Grep")
map("<leader>fw", "grep_cword", "Grep word")
map("<leader>fl", "blines", "Buffer lines")
map("<leader>fh", "helptags", "Help")
map("<leader>fk", "keymaps", "Keymaps")
map("<leader>fd", "diagnostics_document", "Diagnostics")
map("<leader>fc", "colorschemes", "Colorschemes")
map("<leader>fq", "quickfix", "Quickfix")
map("<leader>f.", "resume", "Resume last picker")
map("<leader>gc", "git_commits", "Git commits")
map("<leader>gs", "git_status", "Git status")
vim.keymap.set("x", "<leader>fw", function() fzf.grep_visual() end, { desc = "Grep selection" })
vim.keymap.set("n", "<leader>fn", function() fzf.files { cwd = vim.fn.stdpath "config" } end, { desc = "Neovim config" })
