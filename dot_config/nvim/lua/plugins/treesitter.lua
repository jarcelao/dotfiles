-- Rebuild parsers whenever nvim-treesitter is installed/updated. Must be registered before vim.pack.add.
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local d = ev.data
    if d.spec.name == "nvim-treesitter" and (d.kind == "install" or d.kind == "update") then
      if not d.active then vim.cmd.packadd "nvim-treesitter" end
      vim.cmd "TSUpdate"
    end
  end,
})

vim.pack.add {
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
}

local ts = require "nvim-treesitter"
local parsers = {
  "bash", "c", "css", "diff", "fish", "gitcommit", "gitignore", "html", "javascript", "json",
  "lua", "luadoc", "markdown", "markdown_inline", "python", "query", "regex", "rust", "toml", "tsx",
  "typescript", "vim", "vimdoc", "yaml",
}
ts.install(parsers)

-- Highlight + indent for any filetype with an installed parser
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if not lang or not pcall(vim.treesitter.start, ev.buf, lang) then return end
    vim.wo[0][0].foldmethod = "expr"
    vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- Textobjects
require("nvim-treesitter-textobjects").setup { select = { lookahead = true }, move = { set_jumps = true } }
local select = require("nvim-treesitter-textobjects.select").select_textobject
local move = require "nvim-treesitter-textobjects.move"
for lhs, query in pairs {
  af = "@function.outer", ["if"] = "@function.inner",
  ac = "@class.outer", ic = "@class.inner",
  aa = "@parameter.outer", ia = "@parameter.inner",
  ao = "@conditional.outer", io = "@conditional.inner",
  al = "@loop.outer", il = "@loop.inner",
} do
  vim.keymap.set({ "x", "o" }, lhs, function() select(query, "textobjects") end, { desc = query })
end
for key, query in pairs { f = "@function.outer", c = "@class.outer", a = "@parameter.inner" } do
  vim.keymap.set({ "n", "x", "o" }, "]" .. key, function() move.goto_next_start(query, "textobjects") end, { desc = "Next " .. query })
  vim.keymap.set({ "n", "x", "o" }, "[" .. key, function() move.goto_previous_start(query, "textobjects") end, { desc = "Prev " .. query })
end
