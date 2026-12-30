#!/usr/bin/env bash
set -euo pipefail

packages={
	# Firmware and hardware
	linux-firmware
	fwupd
	microcode_ctl
	btrfs-progs
	util-linux
	pciutils
	usbutils
	brightnessctl
	# Sway Desktop
	sway
	sway-config-upstream
	swaybg
	swayidle
	swaylock
	quickshell
	# Desktop Applications
	firefox
	foot
	lite-xl
	kate
	# Audio
	pipewiare
	pipewire-pulseaudio
	pulseaudio-utils
	pipewire-alsa
	alsa-sof-firmware
	alsa-ucm
	alsa-utils
	pipewire-utils
	wireplumber
	pavucontrol-qt
	# Networking
	NetworkManager
	NetworkManager-wifi
	firewalld
	# Power Management
	tlp
	tlp-pd
	upower
	# Bluetooth
	bluez
	# Desktop Integration
	lxqt-policykit
	xdg-utils
	xdg-desktop-portal
	xdg-desktop-portal-wlr
	xdg-desktop-portal-lxqt
	qt6-gtwayland
	# Utilities
	git
	rsync
	unqip
	nano
	neovim
	fd-find
	ripgrep
	jq
	# Content
	wl-clipboard
	grim
	slurp
}

sudo dnf install "${packages[@]}"
