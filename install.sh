#!/usr/bin/env bash
set -Eeuo pipefail

python3 -m venv /opt/venv
/opt/venv/bin/python -m pip install --upgrade pip wheel
if [[ -f /app/requirements.txt ]]; then
  /opt/venv/bin/pip install -r /app/requirements.txt
fi

echo
echo "Python environment ready: /opt/venv"
echo "Activate it with: source /opt/venv/bin/activate"
