# ✨ Caelestia Dotfiles

![Arch Linux](https://img.shields.io/badge/OS-Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black)
![GNU Stow](https://img.shields.io/badge/Manage-GNU%20Stow-2C3E50?style=for-the-badge&logo=gnu&logoColor=white)

Konfigurasi pribadi untuk **Arch Linux + Hyprland (Caelestia)** yang dikelola menggunakan `GNU Stow`.

---

## 📸 Preview

| Homescreen | Terminal & Editor |
| :---: | :---: |
| ![Homescreen](assets/homescreen.png) | ![Terminal](assets/terminal.png) |

> [!TIP]
> Taruh screenshot kamu di folder `assets/` dengan nama `homescreen.png` dan `terminal.png` agar otomatis tampil di sini.

---

## 🧩 Komponen Utama

| Komponen | Deskripsi | Lokasi |
| :--- | :--- | :--- |
| **Window Manager** | Hyprland | `.config/hypr/` |
| **Shell & Bar** | Caelestia Shell & Quickshell | `.config/caelestia/`, `.config/quickshell/` |
| **Terminal** | Kitty (tema Matugen / Caelestia) | `.config/kitty/` |
| **Editor** | Neovim (NvChad) | `.config/nvim/` |

---

## 🚀 Instalasi

```bash
git clone https://github.com/kenniko/mydotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Script `install.sh` akan menginstal paket yang dibutuhkan (`git`, `stow`, `hyprland`, `neovim`, `kitty`, dan paket Caelestia) lalu membuat symlink otomatis ke `$HOME`.

---

## 📦 Menambahkan Config Baru

Pindahkan folder config ke dalam `~/dotfiles/.config/`, lalu jalankan `stow`:

```bash
mkdir -p ~/dotfiles/.config
mv ~/.config/<nama-app> ~/dotfiles/.config/
cd ~/dotfiles
stow --restow --target="$HOME" .
```
