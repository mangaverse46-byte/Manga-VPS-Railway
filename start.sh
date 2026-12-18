#!/usr/bin/env bash
set -Eeuo pipefail

mkdir -p /data /app/bots
echo "Manga VPS container is running."
echo "Use Railway CLI: railway ssh"
echo "Persistent storage: /data"

# Keep the Railway service alive; open a shell with the Railway CLI.
exec sleep infinity
