#!/usr/bin/env bash
# Dotfiles installer for a fresh Arch Linux install (Hyprland + Caelestia).
# Safe to re-run. Existing real config folders are moved to a backup, not deleted.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

if [[ $EUID -eq 0 ]]; then
    echo "Do not run this script as root (yay/makepkg refuse to run as root)." >&2
    exit 1
fi

# ---------------------------------------------------------------------------
echo "==> [1/6] Installing official packages..."
sudo pacman -S --needed --noconfirm \
    git base-devel stow \
    hyprland kitty \
    neovim tree-sitter-cli wl-clipboard \
    jdk-openjdk \
    adw-gtk-theme papirus-icon-theme \
    ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji

# ---------------------------------------------------------------------------
echo "==> [2/6] Checking AUR helper..."
AUR_HELPER=""
if command -v yay &>/dev/null; then
    AUR_HELPER="yay"
elif command -v paru &>/dev/null; then
    AUR_HELPER="paru"
else
    echo "    No AUR helper found, installing yay..."
    tmpdir="$(mktemp -d)"
    git clone https://aur.archlinux.org/yay.git "$tmpdir/yay"
    (cd "$tmpdir/yay" && makepkg -si --noconfirm)
    rm -rf "$tmpdir"
    AUR_HELPER="yay"
fi
echo "    Using: $AUR_HELPER"

# ---------------------------------------------------------------------------
echo "==> [3/6] Installing Caelestia packages..."
"$AUR_HELPER" -S --needed --noconfirm caelestia-shell caelestia-cli

# ---------------------------------------------------------------------------
echo "==> [4/6] Backing up existing configs that would conflict with stow..."
mkdir -p "$HOME/.config"
shopt -s nullglob dotglob
for src in "$DOTFILES_DIR"/.config/*; do
    name="$(basename "$src")"
    target="$HOME/.config/$name"
    # Real file/folder (not already a symlink): move it away so stow can link.
    if [[ -e "$target" && ! -L "$target" ]]; then
        mkdir -p "$BACKUP_DIR/.config"
        echo "    backup: ~/.config/$name -> $BACKUP_DIR/.config/$name"
        mv "$target" "$BACKUP_DIR/.config/$name"
    fi
done
shopt -u nullglob dotglob

# ---------------------------------------------------------------------------
echo "==> [5/6] Linking dotfiles with GNU Stow..."
cd "$DOTFILES_DIR"
stow --restow --target="$HOME" .

# ---------------------------------------------------------------------------
echo "==> [6/6] Installing Neovim plugins (headless)..."
nvim --headless "+Lazy! sync" +qa || echo "    (plugin sync reported a problem; open nvim once to retry)"

echo
echo "==> Done!"
echo "    Next steps:"
echo "      1. Open nvim and run :MasonInstallAll (installs jdtls, stylua, html/css LSP)."
echo "      2. Log out and start Hyprland."
[[ -d "$BACKUP_DIR" ]] && echo "    Old configs were backed up to: $BACKUP_DIR"
echo "    Not included in this repo: wallpapers, .bashrc, .gitconfig, SSH/GPG keys, Steam/Firefox."
