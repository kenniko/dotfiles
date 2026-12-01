#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing required packages (git, stow)..."
sudo pacman -S --needed --noconfirm git stow

# Uncomment baris di bawah jika ingin otomatis install Caelestia lewat AUR helper (yay/paru)
# if command -v yay &>/dev/null; then
#     yay -S --needed --noconfirm caelestia-shell caelestia-cli
# elif command -v paru &>/dev/null; then
#     paru -S --needed --noconfirm caelestia-shell caelestia-cli
# fi

echo "==> Linking dotfiles with GNU Stow..."
cd "$DOTFILES_DIR"
stow --restow --target="$HOME" .

echo "==> Done! Caelestia dotfiles are now linked."
