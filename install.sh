#!/usr/bin/env bash
# Symlink the dotfiles in this repo into $HOME. Idempotent.
# Existing regular files are moved aside to <name>.bak-YYYYMMDD before linking.
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d)"

link() {                      # link <repo-relative source> <absolute target>
    local src="$REPO/$1" dst="$2"
    mkdir -p "$(dirname "$dst")"
    if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
        echo "ok      $dst"; return
    fi
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mv "$dst" "$dst.bak-$STAMP"; echo "backup  $dst -> $dst.bak-$STAMP"
    fi
    ln -sfn "$src" "$dst"; echo "linked  $dst -> $src"
}

link config/ghostty/config                 "$HOME/.config/ghostty/config"
link config/fish/config.fish               "$HOME/.config/fish/config.fish"
link config/fish/fish_plugins              "$HOME/.config/fish/fish_plugins"
link config/starship.toml                  "$HOME/.config/starship.toml"
link config/yazi/theme.toml                "$HOME/.config/yazi/theme.toml"
link config/yazi/package.toml              "$HOME/.config/yazi/package.toml"
link config/btop/btop.conf                 "$HOME/.config/btop/btop.conf"
link config/btop/themes/catppuccin_mocha.theme "$HOME/.config/btop/themes/catppuccin_mocha.theme"
link config/btop/themes/catppuccin_latte.theme "$HOME/.config/btop/themes/catppuccin_latte.theme"
link gitconfig                             "$HOME/.gitconfig"

echo; echo "Done. Reload Ghostty with ctrl+shift+comma; open a new fish shell."
