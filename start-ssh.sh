#!/usr/bin/env bash
set -euo pipefail

# 1. Pastikan SSH key ada (dibutuhkan tmate agar muncul session penuh)
mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
  ssh-keygen -t ed25519 -f "$HOME/.ssh/id_ed25519" -N "" >/dev/null
fi

# 2. Install tmate jika belum ada
if ! command -v tmate >/dev/null 2>&1; then
  sudo apt-get update -qq && sudo apt-get install -y -qq tmate
fi

# 3. Jalankan tmate di background dan cetak alamat SSH-nya
SOCKET="/tmp/tmate.sock"
rm -f "$SOCKET"
tmate -S "$SOCKET" new-session -d
tmate -S "$SOCKET" wait tmate-ready

echo "=== SALIN PERINTAH INI KE TERMUX ==="
tmate -S "$SOCKET" display -p '#{tmate_ssh}'
echo "=== READ-ONLY (JANGAN DIPAKAI) ==="
tmate -S "$SOCKET" display -p '#{tmate_ssh_ro}'
