#!/bin/bash

###########################################################################

set -e

echo "✅ Starting WSL Arch bootstrap..."

# Sync system clock
timedatectl set-ntp true

# Update system
pacman -Syu --noconfirm

# Install base packages you likely want everywhere
pacman -S --noconfirm base-devel git curl wget unzip nano man sudo

# (Optional: extra stuff for future convenience, add as you wish)
# pacman -S --noconfirm zsh neovim starship fzf

# Add user (optional — usually WSL runs as root initially)
# useradd -m -G wheel -s /bin/bash username
# passwd username
# echo "%wheel ALL=(ALL) ALL" >> /etc/sudoers

# Install Nix package manager
echo "✅ Installing Nix..."
curl -L https://nixos.org/nix/install | sh

# Activate Nix (only needed for first-time shell)
. ~/.nix-profile/etc/profile.d/nix.sh

# Enable flakes + experimental features
mkdir -p ~/.config/nix
echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf

echo "✅ WSL Arch bootstrap complete!"

###########################################################################

# Install nix
sh <(curl -L https://nixos.org/nix/install) --daemon

# Enable flakes + experimental features
mkdir -p ~/.config/nix
echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf

# Install chezmoi
nix profile install --inputs-from nixpkgs chezmoi

# Clone and apply dotfiles later
