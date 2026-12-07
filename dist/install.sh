#!/bin/sh
# Instalador sin Homebrew: curl -fsSL <url>/install.sh | sh
set -e
ARCH=$(uname -m); [ "$ARCH" = "x86_64" ] && ARCH=amd64; [ "$ARCH" = "aarch64" ] && ARCH=arm64
OS=$(uname -s | tr A-Z a-z)
TMP=$(mktemp -d)
curl -fsSL "https://github.com/brssimple/homebrew-tap/releases/download/v0.1.0/portn-$OS-$ARCH.tar.gz" | tar -xz -C "$TMP"
sudo install -m 0755 "$TMP/portn" /usr/local/bin/portn
rm -rf "$TMP"
echo "Listo. Ejecuta: portn"
