# Nixx 1.0

A Linux distribution built on Debian 13 with its own desktop look.

## Get the ISO
GitHub builds it automatically after each change: open the Actions tab, pick the latest
green **Build Nixx** run, download `nixx-iso` and unzip it to get nixx.iso.

On a Debian 13 machine instead: `sudo apt install live-build && sudo bash build.sh`

## Run it in an emulator
VirtualBox: new VM, type Linux / Debian 64-bit, 4096 MB RAM, 2 CPUs, 30 GB disk,
video memory 128 MB, attach nixx.iso, start.
QEMU: `qemu-system-x86_64 -enable-kvm -m 4G -smp 2 -vga virtio -cdrom nixx.iso`
(leave out -enable-kvm outside Linux).
Emulators do not see your Wi-Fi card. They use the computer's connection as "wired".

## Install on a computer (64-bit Intel or AMD)
1. BACK UP your files. "Erase disk" deletes everything on the chosen drive.
2. Write nixx.iso to a USB stick (8 GB or more) with balenaEtcher or Rufus.
3. Boot from the stick (boot menu key is often F12, F9 or Esc).
4. Try it first, check Wi-Fi works, then click "Install Nixx".
If it will not boot, turn off Secure Boot and try again.

## Wi-Fi
Click the network icon at the top right, pick your network, type the password.
Terminal: `nixx wifi`

## Terminal
Super+Enter or Super+T opens it, F12 drops one down. Type `nixx` for commands.

## Apps and games
Included: Firefox, Files, text editor, VLC, Mines, 2048, Solitaire, SuperTux, Nixx Snake.
More: the Apps store (includes Flathub) or `nixx install NAME`.
Windows .exe programs do not run out of the box.

## Crash screens
- App crash: full-screen Nixx crash page. Test: `nixx crash app`
- Kernel panic: QR-code panic screen from the kernel. Test: `nixx crash panic`
  (needs a supported graphics driver; the proprietary NVIDIA one is not).

Live session login: user `nixx`, password `live`.
