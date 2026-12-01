# Dotfiles Caelestia

Repository konfigurasi Caelestia untuk Arch Linux menggunakan `GNU Stow`.

## Cara Pakai (Setelah Install Ulang Arch)

```bash
git clone https://github.com/USERNAME_KAMU/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Menambahkan Config ke Repo

Pindahkan folder config ke dalam `~/dotfiles/.config/`, lalu jalankan `stow`:

```bash
mkdir -p ~/dotfiles/.config
mv ~/.config/caelestia ~/dotfiles/.config/
cd ~/dotfiles
stow .
```
