#!/bin/bash

sudo sed -i "s/^#Color/Color/" /etc/pacman.conf
sudo sed -i "s/^#ParallelDownloads = 5/ParallelDownloads = 2/" /etc/pacman.conf
sudo sed -i "s/^#VerbosePkgLists/VerbosePkgLists/" /etc/pacman.conf

chsh -s /bin/fish $USER

cd /tmp
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si --noconfirm
cd ..
rm -rf paru

cd $HOME
git clone https://github.com/cgimenes/dotfiles.git
cd $HOME/dotfiles

stow alacritty
stow aliks
stow atuin
stow autorandr
stow awesome
stow bash
stow bat
stow bin
stow bspwm
stow btop
stow claude
stow copilot
# stow cranberry
stow distrobox
stow dunst
stow emacs
stow eww
stow fish
stow fonts
stow foot
stow ghostty
stow git
stow gsimplecal
stow hyprland
stow i3
stow jankyborders
stow kanshi
stow kitty
stow lazygit
stow mangowc
stow mpv
stow ncspot
stow niri
stow noctalia
stow nvim
stow orage
stow pet
stow picom
stow polybar
stow rg
stow rofi
# stow scripts
# stow setup
stow shikane
# stow sketchybar
# stow skhd
stow starship
stow sway
stow swayidle
stow systemd
stow television
stow tmux
stow umbriel
stow wezterm
stow xmonad
stow xorg
stow yabai
stow yazi
stow zathura
stow zsh
