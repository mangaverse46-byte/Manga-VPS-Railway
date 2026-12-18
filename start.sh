#!/usr/bin/env bash
set -Eeuo pipefail

: "${SSH_USER:?Set SSH_USER in Railway Variables}"
: "${SSH_PASSWORD:?Set SSH_PASSWORD in Railway Variables}"
SSH_PORT="${SSH_PORT:-2222}"

if [[ ! "$SSH_USER" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
  echo "SSH_USER must start with a lowercase letter or underscore and contain only lowercase letters, digits, _ or -." >&2
  exit 1
fi

if (( ${#SSH_PASSWORD} < 12 )); then
  echo "SSH_PASSWORD must be at least 12 characters long." >&2
  exit 1
fi

if [[ ! "$SSH_PORT" =~ ^[0-9]+$ ]] || (( SSH_PORT < 1 || SSH_PORT > 65535 )); then
  echo "SSH_PORT must be a valid TCP port." >&2
  exit 1
fi

mkdir -p /data /app/bots /run/sshd

if ! id "$SSH_USER" >/dev/null 2>&1; then
  useradd --create-home --shell /bin/bash "$SSH_USER"
fi

printf '%s:%s\n' "$SSH_USER" "$SSH_PASSWORD" | chpasswd
usermod -aG sudo "$SSH_USER"

cat > /etc/ssh/sshd_config.d/railway.conf <<EOF
Port $SSH_PORT
AddressFamily any
ListenAddress 0.0.0.0
PermitRootLogin no
PasswordAuthentication yes
KbdInteractiveAuthentication no
PubkeyAuthentication yes
UsePAM yes
X11Forwarding no
AllowUsers $SSH_USER
EOF

/usr/sbin/sshd
echo "Manga VPS container is running."
echo "SSH user: $SSH_USER"
echo "SSH server listening on port: $SSH_PORT"
echo "Persistent storage: /data"
echo "For terminal access, you can also use: railway ssh"

exec sleep infinity
