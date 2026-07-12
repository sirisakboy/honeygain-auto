#!/bin/bash
# Run Honeygain Lucky Pot claim locally

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Check if secrets.py exists in HoneygainBot
if [ -f "/home/boy/HoneygainBot/secrets.py" ]; then
    echo "Using Python Selenium bot..."
    cd /home/boy/HoneygainBot
    source venv/bin/activate 2>/dev/null || true
    python3 HoneygainBot.py
elif [ -f "/home/boy/.env" ]; then
    echo "Using Docker container..."
    source /home/boy/.env
    docker run --rm \
        -e EMAIL="${HONEYGAIN_EMAIL}" \
        -e PASSWORD="${HONEYGAIN_PASSWORD}" \
        ghcr.io/xterna/honeygain-pot
else
    echo "No credentials found. Please either:"
    echo "1. Create /home/boy/HoneygainBot/secrets.py with email/password"
    echo "2. Create /home/boy/.env with HONEYGAIN_EMAIL and HONEYGAIN_PASSWORD"
    exit 1
fi