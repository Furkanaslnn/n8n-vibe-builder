#!/usr/bin/env bash
# Open a secure local SSH tunnel to your private self-hosted n8n instance.
# Your n8n UI & REST API remain 100% closed to the public internet.
#
# Usage:
#   SSH_USER=ubuntu SSH_HOST=203.0.113.10 ./scripts/ssh-tunnel.example.sh

set -euo pipefail

SSH_USER="${SSH_USER:-your-user}"
SSH_HOST="${SSH_HOST:-your-server-ip-or-host}"
LOCAL_PORT="${LOCAL_PORT:-5678}"
REMOTE_PORT="${REMOTE_PORT:-5678}"

echo "Opening SSH tunnel: http://127.0.0.1:${LOCAL_PORT} -> ${SSH_HOST}:127.0.0.1:${REMOTE_PORT}"
ssh -N -L "${LOCAL_PORT}:127.0.0.1:${REMOTE_PORT}" "${SSH_USER}@${SSH_HOST}"
