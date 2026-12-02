#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing required packages..."
sudo pacman -S --needed --noconfirm \
    git stow base-devel \
    hyprland kitty \
    neovim tree-sitter-cli wl-clipboard \
    jdk-openjdk

echo "==> Installing Caelestia packages..."
if command -v yay &>/dev/null; then
    yay -S --needed --noconfirm caelestia-shell caelestia-cli
elif command -v paru &>/dev/null; then
    paru -S --needed --noconfirm caelestia-shell caelestia-cli
else
    echo "Warning: AUR helper (yay/paru) not found. Install caelestia-shell & caelestia-cli manually."
fi

echo "==> Linking dotfiles with GNU Stow..."
cd "$DOTFILES_DIR"
stow --restow --target="$HOME" .

echo "==> Done! Open nvim and run :MasonInstallAll to install LSP servers (jdtls, etc)."
