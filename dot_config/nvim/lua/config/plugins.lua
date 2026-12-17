-- Each module installs (vim.pack.add) and configures its own plugins.
-- Order matters: colorscheme first so later UI plugins pick up highlights.
for _, mod in ipairs { "colorscheme", "treesitter", "mini", "fzf", "oil", "flash", "gitsigns", "whichkey" } do
  local ok, err = pcall(require, "plugins." .. mod)
  if not ok then vim.notify(("plugins.%s failed:\n%s"):format(mod, err), vim.log.levels.ERROR) end
end
