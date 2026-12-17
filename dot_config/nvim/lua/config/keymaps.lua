local map = function(mode, lhs, rhs, desc, opts)
  vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { desc = desc, silent = true }, opts or {}))
end

-- Better j/k on wrapped lines
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", "Down", { expr = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", "Up", { expr = true })

-- Windows
map("n", "<C-h>", "<C-w>h", "Go to left window")
map("n", "<C-j>", "<C-w>j", "Go to lower window")
map("n", "<C-k>", "<C-w>k", "Go to upper window")
map("n", "<C-l>", "<C-w>l", "Go to right window")
map("n", "<C-Up>", "<cmd>resize +2<cr>", "Increase height")
map("n", "<C-Down>", "<cmd>resize -2<cr>", "Decrease height")
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", "Decrease width")
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", "Increase width")
map("n", "<leader>-", "<cmd>split<cr>", "Split below")
map("n", "<leader>|", "<cmd>vsplit<cr>", "Split right")
map("n", "<leader>wd", "<C-w>c", "Close window")

-- Buffers
map("n", "]b", "<cmd>bnext<cr>", "Next buffer")
map("n", "[b", "<cmd>bprevious<cr>", "Previous buffer")
map("n", "<leader>bb", "<cmd>e #<cr>", "Alternate buffer")
map("n", "<leader>bd", function()
  local buf = vim.api.nvim_get_current_buf()
  local alt = vim.fn.bufnr "#"
  if alt ~= -1 and alt ~= buf and vim.bo[alt].buflisted then
    vim.cmd.buffer(alt)
  else
    vim.cmd.bprevious()
  end
  if vim.api.nvim_buf_is_valid(buf) then pcall(vim.cmd.bdelete, buf) end
end, "Delete buffer")
map("n", "<leader>bo", function()
  local cur = vim.api.nvim_get_current_buf()
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if b ~= cur and vim.bo[b].buflisted and not vim.bo[b].modified then pcall(vim.cmd.bdelete, b) end
  end
end, "Delete other buffers")

-- Quickfix / diagnostics
map("n", "]q", "<cmd>cnext<cr>", "Next quickfix")
map("n", "[q", "<cmd>cprevious<cr>", "Previous quickfix")
map("n", "<leader>xq", function()
  local open = vim.fn.getqflist({ winid = 0 }).winid ~= 0
  vim.cmd(open and "cclose" or "copen")
end, "Toggle quickfix")
map("n", "<leader>xd", vim.diagnostic.open_float, "Line diagnostics")
map("n", "<leader>xl", vim.diagnostic.setloclist, "Diagnostics to loclist")

-- Editing
map("n", "<Esc>", "<cmd>nohlsearch<cr>", "Clear search highlight")
map({ "n", "x" }, "<leader>w", "<cmd>w<cr>", "Save")
map("n", "<leader>qq", "<cmd>qa<cr>", "Quit all")
map("x", "<", "<gv", "Indent left (keep selection)")
map("x", ">", ">gv", "Indent right (keep selection)")
map("n", "<A-j>", "<cmd>m .+1<cr>==", "Move line down")
map("n", "<A-k>", "<cmd>m .-2<cr>==", "Move line up")
map("x", "<A-j>", ":m '>+1<cr>gv=gv", "Move selection down")
map("x", "<A-k>", ":m '<-2<cr>gv=gv", "Move selection up")
map("n", "J", "mzJ`z", "Join lines (keep cursor)")
map("x", "<leader>p", [["_dP]], "Paste without yanking selection")
map({ "n", "x" }, "<leader>d", [["_d]], "Delete without yanking")
map("n", "n", "nzzzv", "Next match (centered)")
map("n", "N", "Nzzzv", "Previous match (centered)")
map("n", "<C-d>", "<C-d>zz", "Half page down (centered)")
map("n", "<C-u>", "<C-u>zz", "Half page up (centered)")
map("i", ",", ",<c-g>u", "Undo break")
map("i", ".", ".<c-g>u", "Undo break")
map("n", "<leader>ur", "<cmd>set relativenumber!<cr>", "Toggle relative numbers")
map("n", "<leader>uw", "<cmd>set wrap!<cr>", "Toggle wrap")

-- Terminal
map("t", "<Esc><Esc>", [[<C-\><C-n>]], "Exit terminal mode")
map("n", "<leader>tt", "<cmd>botright 15split | terminal<cr>i", "Terminal")
