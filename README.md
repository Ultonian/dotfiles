# dotfiles

Terminal setup shared across my Fedora machines (Framework 16, Framework Desktop, Framework 12):
Ghostty (Modus Vivendi, opaque, title bar on) + fish + starship Catppuccin powerline (Latte palette,
two-tone text) + lsd / bat / fzf / zoxide / yazi / btop / lazygit / git-delta.

## Screenshots

Fish with the starship prompt, fastfetch greeting and `lsd` listing:

![fish shell with starship prompt, fastfetch and lsd](screenshots/shell.png)

| yazi | btop |
|---|---|
| ![yazi file manager previewing config.fish](screenshots/yazi.png) | ![btop system monitor](screenshots/btop.png) |

| lazygit | git-delta (side by side) |
|---|---|
| ![lazygit showing the repo](screenshots/lazygit.png) | ![git diff rendered by delta](screenshots/delta.png) |

## New machine

```bash
git clone https://github.com/Ultonian/dotfiles.git ~/src/dotfiles
cd ~/src/dotfiles
./install.sh       # symlinks configs into ~/.config and ~/.gitconfig
./bootstrap.sh     # packages, coprs, starship, fisher, yazi flavors (needs sudo)
```

## Existing machine

```bash
cd ~/src/dotfiles && git pull && ./install.sh
```

Machine that already has the packages but not the repo yet:

```bash
git clone https://github.com/Ultonian/dotfiles.git ~/src/dotfiles && ~/src/dotfiles/install.sh
```

`install.sh` is idempotent. Anything it replaces is kept beside the link as `*.bak-YYYYMMDD`.
Edit the files through the symlinks (or in the repo), then commit and push.

## Layout

| Repo path | Links to |
|---|---|
| `config/ghostty/config` | `~/.config/ghostty/config` |
| `config/fish/config.fish`, `config/fish/fish_plugins` | `~/.config/fish/` |
| `config/starship.toml` | `~/.config/starship.toml` |
| `config/yazi/theme.toml`, `config/yazi/package.toml` | `~/.config/yazi/` |
| `config/btop/btop.conf`, `config/btop/themes/*.theme` | `~/.config/btop/` |
| `gitconfig` | `~/.gitconfig` |

Not tracked on purpose: `~/.config/fish/{functions,conf.d,fish_variables}` (fisher regenerates them),
`~/.gitconfig.local` (name, email and any per-project `includeIf` rules; the tracked `gitconfig` includes it if it exists).

## Notes

- Ghostty: `ghostty +validate-config` checks the config. `global:` keybinds (quick terminal) make GNOME
  show a one-time shortcut-permission dialog; approve it once or it reappears on every reload.
- Starship icons render without a Nerd Font because Ghostty bundles Symbols Nerd Font as fallback.
- `background-blur` does nothing on GNOME.

## Credits and license

My own files are under the [MIT license](LICENSE). Bundled third-party pieces keep their upstream licenses:

- `config/btop/themes/catppuccin_*.theme` come from [catppuccin/btop](https://github.com/catppuccin/btop) (MIT).
- `config/starship.toml` is based on the Catppuccin Powerline preset from [starship](https://starship.rs/presets/catppuccin-powerline) (ISC).
