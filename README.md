# Hyprland Dotfiles

My linux dotfiles. A work in progress.

## Hyprpaper

Hyprpaper expects a `~/.wallpaper` folder to load wallpapers.

## Zsh plugins

The `.zshrc` expects a `~/.zsh` folder with these plugins:

- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- [zsh-history-substring-search](https://github.com/zsh-users/zsh-history-substring-search)
- [Catppuccin for zsh-syntax-highlighting](https://github.com/catppuccin/zsh-syntax-highlighting) (copy `themes/catppuccin_mocha-zsh-syntax-highlighting.zsh` into `~/.zsh`)

## Tmux

1. Install TPM by following the instructions at [tmux-plugins/tpm](https://github.com/tmux-plugins/tpm).
2. Start `tmux` and source the config: press `Ctrl+b`, then `:`, type `source-file ~/.tmux.conf` and press `Enter`.
3. Install the plugins: press `Ctrl+b`, then `Shift+i`.
