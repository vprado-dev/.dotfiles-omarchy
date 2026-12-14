# .dotfiles

Dotfiles for [Omarchy](https://omarchy.org): zsh layered on top of Omarchy's
defaults, plus git config. Managed with GNU Stow.

## Install

```sh
git clone <repo-url> ~/.dotfiles
cd ~/.dotfiles
make install
```

`make install` will:

- install `stow`, `zsh`, `zsh-autosuggestions` and `zsh-syntax-highlighting` with pacman
- stow `zsh/` and `uwsm/` into `~` and set zsh as the login shell
- back up Omarchy's `~/.config/git/config` and stow `git/` in its place

Log out and back in for the shell change to take effect.

## Layout

- `zsh/.zshenv`: Omarchy env bootstrap (`OMARCHY_PATH`, `PATH`)
- `zsh/.zshrc`: Omarchy envs, aliases and functions, plus mise, starship, zoxide, fzf and the zsh plugins
- `zsh/.zaliases`: personal aliases
- `uwsm/.config/uwsm/env.d/20-shell`: sets `SHELL=zsh` for the desktop session, so new terminals open zsh
- `git/.config/git/config`: Omarchy's git defaults merged with user settings
