#!/data/data/com.termux/files/usr/bin/bash
set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"

pkg install bash iproute2 curl inetutils -y

mkdir -p "$HOME/.local/bin"

chmod +x "$ROOT/toolkit.sh"

cp "$ROOT/toolkit.sh" "$HOME/.local/bin/rafimwifi"

ln -sf "$HOME/.local/bin/rafimwifi" "$PREFIX/bin/rafimwifi"

echo "RAFIM WIFI INSPECTOR PRO installed!"
echo "Run: rafimwifi"
