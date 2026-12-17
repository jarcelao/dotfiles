echo's neovim config. Requires Neovim 0.12+ (uses `vim.pack`).

```
init.lua                 leader + requires
lua/config/options.lua   options
lua/config/keymaps.lua   keymaps (leader groups registered in plugins/whichkey.lua)
lua/config/autocmds.lua  autocmds
lua/config/plugins.lua   ordered plugin module list
lua/plugins/*.lua        one file per plugin/group: vim.pack.add + setup
```

Dependencies: `git`, `fzf`, `ripgrep`, `tree-sitter-cli`, a C compiler.

Update plugins with `:lua vim.pack.update()`.
