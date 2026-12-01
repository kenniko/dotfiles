#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing required packages (git, stow, hyprland)..."
sudo pacman -S --needed --noconfirm git stow hyprland

echo "==> Installing Caelestia packages..."
if command -v yay &>/dev/null; then
    yay -S --needed --noconfirm caelestia-shell caelestia-cli
elif command -v paru &>/dev/null; then
    paru -S --needed --noconfirm caelestia-shell caelestia-cli
else
    echo "Warning: AUR helper (yay/paru) tidak ditemukan. Install caelestia-shell & caelestia-cli secara manual."
fi

echo "==> Linking dotfiles with GNU Stow..."
cd "$DOTFILES_DIR"
stow --restow --target="$HOME" .

echo "==> Done! Caelestia dotfiles are now linked."
