local aug = vim.api.nvim_create_augroup("user_config", { clear = true })
local au = function(event, opts) vim.api.nvim_create_autocmd(event, vim.tbl_extend("force", { group = aug }, opts)) end

au("TextYankPost", { desc = "Highlight yank", callback = function() vim.hl.on_yank() end })

au("BufReadPost", {
  desc = "Restore cursor position",
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) and vim.bo[ev.buf].buftype == "" then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

au({ "FocusGained", "TermClose", "TermLeave", "BufEnter" }, {
  desc = "Reload files changed on disk",
  callback = function()
    if vim.o.buftype ~= "nofile" and vim.fn.getcmdwintype() == "" then vim.cmd.checktime() end
  end,
})

au("VimResized", { desc = "Equalize splits", callback = function() vim.cmd "tabdo wincmd =" end })

au("BufWritePre", {
  desc = "Create missing parent directories",
  callback = function(ev)
    if ev.match:match "^%w%w+:[\\/][\\/]" then return end
    vim.fn.mkdir(vim.fn.fnamemodify(vim.uv.fs_realpath(ev.match) or ev.match, ":p:h"), "p")
  end,
})

au("FileType", {
  desc = "Close helper buffers with q",
  pattern = { "help", "qf", "man", "checkhealth", "notify", "startuptime" },
  callback = function(ev)
    vim.bo[ev.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true, desc = "Close" })
  end,
})

au("FileType", {
  desc = "Wrap and spell for prose",
  pattern = { "markdown", "gitcommit", "text" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

au("TermOpen", {
  desc = "Clean terminal buffers",
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
  end,
})
