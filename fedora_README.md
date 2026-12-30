Configuration

## Firmware

| Package          | Importance  | Reason                                                                                                                                  |
| ---------------- | ----------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| `linux-firmware` | Core        | Provides firmware for supported hardware devices.                                                                                       |
| `fwupd`          | Core        | Allows you to maintain your Dell's supported BIOS and device firmware from Linux.                                                       |
| `microcode_ctl`  | Core        | Provides Intel CPU microcode updates. Likely included in the Fedora base installation, but verify.                                      |
| `btrfs-progs`    | Core        | Provides the tools for creating, inspecting, maintaining and managing Btrfs filesystems.                                                |
| `util-linux`     | Dependency  | Fundamental Linux system utilities for mounts, storage devices, sessions and other operating system tasks.                              |
| `pciutils`       | Recommended | Provides tools to identify and inspect devices connected over PCI and PCI Express.                                                      |
| `usbutils`       | Recommended | Provides tools to identify and inspect connected USB devices.                                                                           |
| `brightnessctl`  | Recommended | Reads and changes hardware brightness levels. Useful for your Latitude's screen brightness keys and potentially its keyboard backlight. |

## Sway and Desktop Infrastructure

| Package                | Importance  | What it does and why you need it                                                                                                                                                             |
| ---------------------- | ----------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `sway`                 | Core        | Your Wayland compositor and tiling window manager. It manages windows, workspaces, input devices, displays, and window placement.                                                            |
| `sway-config-upstream` | Core        | Provides the standard upstream Sway configuration, packaged by Fedora. Gives you sensible default keybindings, workspace management and window behavior without writing everything yourself. |
| `swaybg`               | Recommended | Displays desktop wallpapers through Wayland. Used by Sway's `output ... bg` configuration command.                                                                                           |
| `swayidle`             | Recommended | Monitors user inactivity and executes commands after a specified timeout. Allows you to turn off displays, lock your computer, or suspend it automatically.                                  |
| `swaylock`             | Recommended | Locks your Wayland session and requires authentication to unlock it. Particularly important for a laptop.                                                                                    |
| `quickshell`           | Core        | A QtQuick/QML toolkit for building desktop interfaces, including your status bar, launcher, control center, audio controls and other modules.                                                |


## Desktop Applications

| Package         | Importance  | What it does and why you need it                                                                                                        |
| --------------- | ----------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| `foot`          | Recommended | A lightweight, Wayland-native terminal emulator. It gives you a graphical terminal running Bash without requiring GTK or Qt.            |
| `firefox`       | Recommended | Web browser                                                                                                                             |


## Audio Infrastructure

| Package               | Importance  | What it does and why you need it                                                                                                                                   |
| --------------------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `pipewire`            | Core        | The multimedia server that processes and routes audio and video streams between applications and hardware.                                                         |
| `pipewire-pulseaudio` | Recommended | Implements the PulseAudio protocol using PipeWire. Allows applications written for PulseAudio to continue working without running the original PulseAudio server.  |
| `pulseaudio-utils`    | REcommended | Provides `pactl` if any of your existing Quickshell audio modules rely on it.                                                                                      |
| `pipewire-alsa`       | Recommended | Provides ALSA compatibility, allowing traditional ALSA applications to route their audio through PipeWire.                                                         |
| `alsa-sof-firmware`   | Recommended | Contains Sound Open Firmware binaries and topology files for supported audio processors, including modern Intel systems.                                           |
| `alsa-ucm`            | Recommended | Provides hardware-specific audio configurations describing how inputs and outputs should be named, configured and routed.                                          |
| `alsa-utils`          | Optional    | Provides command-line tools for inspecting, testing and troubleshooting audio hardware.                                                                            |
| `pipewire-utils`      | Optional    | Provides command-line tools for inspecting, monitoring and troubleshooting PipeWire.                                                                               |
| `wireplumber`         | Core        | PipeWire's session and policy manager. Handles device selection, audio routing, default speakers, Bluetooth audio and other audio policies. Also supplies `wpctl`. |
| `pavucontrol-qt`      | Optional    | A Qt-based graphical audio mixer for managing application volumes, input devices, output devices and audio profiles.                                               |

## Network Management

| Package               | Importance  | What it does and why you need it                                                                                     |
| --------------------- | ----------- | -------------------------------------------------------------------------------------------------------------------- |
| `NetworkManager`      | Core        | Manages network interfaces, IP addresses, DNS, Ethernet, Wi-Fi connections and network profiles.                     |
| `NetworkManager-wifi` | Core        | Adds wireless networking support to NetworkManager. Important for your Latitude's Wi-Fi adapter.                     |
| `firewalld`           | Recommended | Manages the system firewall, including network zones, allowed services and traffic-filtering rules.                  |

## Laptop Power Management

| Package  | Importance  | What it does and why you need it                                                    |
| -------- | ----------- | ----------------------------------------------------------------------------------- |
| `tlp`    | Recommended | Power management daemon                                                             |
| `tlp-pd` | Recommended | Extra interface details for tlp                                                     |
| `upower` | Recommended | Provides standardized battery, charging and power-source information through D-Bus. |

## Bluetooth

|Package|Importance|What it does and why you need it|
|---|---|---|
|`bluez`|Recommended|The standard Linux Bluetooth protocol stack and associated management services. Provides the functionality required to discover, pair and communicate with Bluetooth devices.|

## Desktop Integration and Background Infrastructure

| Package                   | Importance  | What it does and why you need it                                                                                                                             |
| ------------------------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `lxqt-policykit`          | Recommended | Provides graphical authentication prompts when applications request privileged actions. It does not install the entire LXQt desktop.                         |
| `dbus-tools`              | Recommended | Supplies command-line utilities for communicating with D-Bus and managing its activation environment.                                                        |
| `xdg-utils`               | Recommended | Provides standardized commands for opening files, launching URLs, identifying file types and managing default applications.                                  |
| `xdg-desktop-portal`      | Recommended | Provides standardized interfaces through which applications request desktop services, including screen sharing and file selection.                           |
| `xdg-desktop-portal-wlr`  | Recommended | Implements screenshot and screen-sharing portal functionality for compatible Wayland compositors such as Sway.                                               |
| `xdg-desktop-portal-lxqt` | Recommended | Application support for portal-based file dialogs.                                                                                                           |
| `qt6-qtwayland`           | Dependency  | Provides Qt 6 Wayland platform support. Important for running Qt-based applications natively under Sway; DNF may already install it through another package. |

## Utilities

| Package   | Importance  | What it does and why you need it                                               |
| --------- | ----------- | ------------------------------------------------------------------------------ |
| `git`     | Recommended | Version control for your source code, dotfiles and installation configuration. |
| `rsync`   | Recommended | Efficiently synchronizes files and directories locally or over a network.      |
| `unzip`   | Optional    | Extracts ZIP archives.                                                         |
| `nano`    | Optional    | A simple terminal-based text editor. Useful for emergency configuration edits. |
| `neovim`  | Optional    | A less-than-simple terminal-based text editor.                                 |
| `fd-find` | Optional    | File search                                                                    |
| `ripgrep` | Optional    | File search                                                                    |
| `jq`      | Optional    | JSON processing                                                                |


## Clipboard and Screenshots

| Package        | Importance  | What it does and why you need it                                                                     |
| -------------- | ----------- | ---------------------------------------------------------------------------------------------------- |
| `wl-clipboard` | Recommended | Supplies `wl-copy` and `wl-paste` for accessing the Wayland clipboard from the terminal and scripts. |
| `grim`         | Optional    | Captures screenshots under compatible Wayland compositors.                                           |
| `slurp`        | Optional    | Lets you interactively select a rectangular screen region, often for screenshots.                    |


```bash
# Screenshot the entire desktop
grim screenshot.png

# Select a region and save it
grim -g "$(slurp)" screenshot.png

# Copy a selected screenshot to the clipboard
grim -g "$(slurp)" - | wl-copy
```


## Fonts

| Package                                 | Importance  | What it does and why you need it                                                            |
| --------------------------------------- | ----------- | ------------------------------------------------------------------------------------------- |
| `google-noto-sans-fonts`                | Recommended | General-purpose sans-serif font family for interfaces and applications.                     |
| `google-noto-sans-mono-fonts`           | Recommended | Monospaced font family suitable for terminals, code editors, and command-line applications. |
| `google-roboto-fonts`                   | Recommended | Roboto                                                                                      |
| `rsms-inter-vf-fonts`                   | Recommended | Inter                                                                                       |
| `iosevka-fonts`<br>`iosevka-term-fonts` | Recommended | Iosevka<br>Install from source                                                              |
