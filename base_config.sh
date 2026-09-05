#!/usr/bin/env bash

set -euo pipefail

# Must be run as root
if [[ $EUID -ne 0 ]]; then
    echo "Please run this script as root."
    exit 1
fi

echo "Updating package database and upgrading system..."
pacman -Syu --noconfirm


PACKAGES=(
    # DEVELOPMENT
    base-devel
    git
    openssh
    github-cli

    # NETWORK / DOWNLOADS
    curl
    wget

    # ARCHIVES
    unzip
    zip
    tar

    # TEXT EDITORS
    neovim
    nano

    # SYSTEM UTILITIES
    htop
    man-db
    man-pages
    bash-completion
    tlp
    tlp-rdw
    dosfstools
    parted

    # BLUETOOTH
    bluez
    bluez-utils

    # AUDIO
    pavucontrol
    pipewire
    pipewire-pulse
    pipewire-alsa
    alsa-firmware
    sof-firmware
    linux-firmware-intel

    # BRIGHTNESS
    brightnessctl

    # SECURITY
    ufw

    # DESKTOP ENVIRONMENT
    hyprland
    kitty
    wofi
    quickshell

    # SCREENSHOT
    grim
    slurp

    # WEB BROWSERS
    firefox
    chromium

    # CLIPBOARD
    wl-clipboard

    # FONTS
    
    # MEDIA
    vlc
    mpv
    imv
)

echo "Installing base packages..."
pacman -S --needed --noconfirm "${PACKAGES[@]}"


echo "Configuring firewall..."

status="$(ufw status 2>/dev/null || true)"
rules="$(ufw show added 2>/dev/null || true)"

if [[ "$status" == *"Status: active"* ]]; then
    echo "UFW is already active. Leaving configuration unchanged."

elif [[ -n "$rules" ]]; then
    echo "UFW has existing rules. Leaving configuration unchanged."
    echo "Enabling UFW..."
    ufw --force enable

else
    echo "UFW is not configured. Applying default configuration..."

    ufw default deny incoming
    ufw default allow outgoing

    # Allow SSH before enabling the firewall
    ufw allow ssh

    ufw --force enable
fi


echo "Enabling services..."

# SSH
systemctl enable --now sshd

# TLP
systemctl enable --now tlp

# UFW
systemctl enable --now ufw

# BLUETOOTH
systemctl enable --now bluetooth


echo "Setup complete!"

