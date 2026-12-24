#!/bin/bash
# Builds nixx.iso. Run as root on Debian 13 (the GitHub workflow does this for you).
set -euo pipefail
cd "$(dirname "$0")"
lb clean || true
lb config \
  --distribution trixie --architectures amd64 --binary-images iso-hybrid \
  --archive-areas "main contrib non-free-firmware" \
  --debian-installer none --memtest none --apt-recommends true \
  --iso-volume NIXX --iso-application Nixx \
  --bootappend-live "boot=live components quiet splash drm.panic_screen=qr_code username=nixx hostname=nixx"
chmod +x config/hooks/normal/*.chroot config/includes.chroot/usr/local/bin/*
lb build 2>&1 | tee build.log
mv live-image-amd64.hybrid.iso nixx.iso
echo "Done: nixx.iso"
