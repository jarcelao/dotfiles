# Neovim config

Hand-rolled, terminal-focused, no IDE features (no LSP/completion). Requires Neovim 0.12+ (uses `vim.pack`).

```
init.lua                 leader + requires
lua/config/options.lua   options
lua/config/keymaps.lua   keymaps (leader groups registered in plugins/whichkey.lua)
lua/config/autocmds.lua  autocmds
lua/config/plugins.lua   ordered plugin module list
lua/plugins/*.lua        one file per plugin/group: vim.pack.add + setup
```

Plugins: catppuccin, nvim-treesitter (+textobjects), mini.nvim, fzf-lua, oil, flash, gitsigns, which-key.

Dependencies: `git`, `fzf`, `ripgrep`, `tree-sitter-cli`, a C compiler.

Update plugins with `:lua vim.pack.update()`. Pinned revisions live in `nvim-pack-lock.json`; since chezmoi
manages this directory, run `chezmoi re-add ~/.config/nvim/nvim-pack-lock.json` after updates.
