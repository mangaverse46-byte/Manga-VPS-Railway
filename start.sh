#!/usr/bin/env bash
set -Eeuo pipefail

: "${SSH_PASSWORD:?Set SSH_PASSWORD in Railway Variables}"
SSH_PORT="${SSH_PORT:-22}"

if (( ${#SSH_PASSWORD} < 12 )); then
  echo "SSH_PASSWORD must be at least 12 characters long." >&2
  exit 1
fi

if [[ ! "$SSH_PORT" =~ ^[0-9]+$ ]] || (( SSH_PORT < 1 || SSH_PORT > 65535 )); then
  echo "SSH_PORT must be a valid TCP port." >&2
  exit 1
fi

mkdir -p /data /app/bots /run/sshd
ssh-keygen -A

printf 'root:%s\n' "$SSH_PASSWORD" | chpasswd

# Explicitly configure SSH for Railway TCP Proxy.
sed -i \
  -e 's/^#\?PermitRootLogin .*/PermitRootLogin yes/' \
  -e 's/^#\?PasswordAuthentication .*/PasswordAuthentication yes/' \
  -e 's/^#\?KbdInteractiveAuthentication .*/KbdInteractiveAuthentication no/' \
  /etc/ssh/sshd_config

cat > /etc/ssh/sshd_config.d/railway.conf <<EOF
Port $SSH_PORT
AddressFamily any
ListenAddress 0.0.0.0
PermitRootLogin yes
PasswordAuthentication yes
KbdInteractiveAuthentication no
PubkeyAuthentication yes
UsePAM yes
X11Forwarding no
EOF

/usr/sbin/sshd -t

echo "Manga VPS container is running."
echo "SSH username: root"
echo "SSH server listening on port: $SSH_PORT"
echo "Persistent storage: /data"

# Keep SSH in the foreground so Railway can monitor the main process.
exec /usr/sbin/sshd -D -e
