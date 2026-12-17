local o = vim.opt

o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.termguicolors = true
o.wrap = false
o.scrolloff = 8
o.sidescrolloff = 8
o.showmode = false
o.laststatus = 3
o.cmdheight = 1
o.pumheight = 12
o.list = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
o.fillchars = { eob = " " }
o.splitright = true
o.splitbelow = true
o.splitkeep = "screen"
o.winborder = "rounded"

o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.smartindent = true
o.shiftround = true
o.breakindent = true
o.virtualedit = "block"
o.formatoptions:remove { "c", "r", "o" }
o.clipboard = "unnamedplus"
o.mouse = "a"
o.confirm = true

o.ignorecase = true
o.smartcase = true
o.inccommand = "split"
o.grepprg = "rg --vimgrep --smart-case"
o.grepformat = "%f:%l:%c:%m"

o.undofile = true
o.swapfile = false
o.autoread = true
o.updatetime = 250
o.timeoutlen = 400
o.completeopt = { "menu", "menuone", "noselect", "popup" }

o.foldlevelstart = 99
o.foldmethod = "indent"

vim.diagnostic.config {
  severity_sort = true,
  float = { border = "rounded" },
}
