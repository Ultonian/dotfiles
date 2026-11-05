#!/usr/bin/env bash
# One-time package setup for a fresh Fedora machine. Run it yourself: it needs sudo.
# Run ./install.sh FIRST so fisher and yazi find their package lists via the symlinks.
set -euo pipefail

sudo dnf copr enable -y scottames/ghostty      # Ghostty 1.4.x (not in Fedora main)
sudo dnf copr enable -y lihaohong/yazi
sudo dnf copr enable -y atim/lazygit
sudo dnf install -y ghostty fish lsd bat fzf zoxide fd-find ripgrep git-delta \
    btop tealdeer timg fastfetch yazi lazygit jetbrains-mono-fonts-all \
    ImageMagick poppler-utils                   # last two: yazi previews

command -v starship >/dev/null || curl -sS https://starship.rs/install.sh | sh

# fish plugins (fisher reads ~/.config/fish/fish_plugins, linked by install.sh)
fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher update'

# yazi flavors listed in config/yazi/package.toml
command -v ya >/dev/null && ya pkg install

echo; echo "Packages done. Open a new Ghostty window."
