# Caelestia Dotfiles

![Arch Linux](https://img.shields.io/badge/OS-Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black)
![GNU Stow](https://img.shields.io/badge/Manage-GNU%20Stow-2C3E50?style=for-the-badge&logo=gnu&logoColor=white)

Personal configuration for **Arch Linux + Hyprland (Caelestia)** which is managed using `GNU Stow`.

---

## Preview

| Homescreen (Hyprland WM) |
| :---: |
| ![Homescreen](assets/homescreen.png) |
| Editor Neovim (NvChad) |
| ![Terminal](assets/terminal.png) |
| Terminal Kitty  (Matugen Theme / Caelestia) |
| ![Terminal](assets/kittyterminal.png) |




## Main Components

| Component | Description | Location |
| :--- | :--- | :--- |
| **Window Manager** | Hyprland | `.config/hypr/` |
| **Shell & Bar** | Caelestia Shell & Quickshell | `.config/caelestia/` |
| **Terminal** | Kitty (tema Matugen / Caelestia) | `.config/kitty/` |
| **Editor** | Neovim (NvChad) | `.config/nvim/` |

---

## Installation

```bash
git clone https://github.com/kenniko/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Script `install.sh` will install the required packages (`git`, `stow`, `hyprland`, `neovim`, `kitty`, and Caelestia packages) then automatically creates symlinks to `$HOME`.

After the first launch of `nvim`, run `:MasonInstallAll` to install the LSP servers (including `jdtls` for Java).

---

## Added New Config

Move the config folder into `~/dotfiles/.config/`, then run it `stow`:

```bash
mkdir -p ~/dotfiles/.config
mv ~/.config/<name-app> ~/dotfiles/.config/
cd ~/dotfiles
stow --restow --target="$HOME" .
```
