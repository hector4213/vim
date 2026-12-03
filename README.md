# dotfiles

My Neovim and tmux configs.

## Layout

- `nvim/`: Neovim config (Lua, [lazy.nvim](https://github.com/folke/lazy.nvim)). Plugin specs live in `nvim/lua/plugins/`.
- `tmux/`: tmux config (prefix `C-t`, vim-style pane navigation, Everforest colors).

## Install

```sh
git clone git@github.com:hector4213/vim.git ~/dotfiles
ln -s ~/dotfiles/nvim ~/.config/nvim
ln -s ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
```

Open `nvim` and lazy.nvim installs the plugins on first launch.
