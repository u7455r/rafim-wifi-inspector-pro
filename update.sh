#!/data/data/com.termux/files/usr/bin/bash
set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"

git -C "$ROOT" pull --ff-only

bash "$ROOT/install.sh"

echo "Update completed!"
