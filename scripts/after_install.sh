#!/bin/bash

set -euo pipefail

APP_DIR="/opt/innewss/app"
VENV_DIR="/opt/innewss/venv"

echo "Preparing Python virtual environment..."

install -d -o ec2-user -g ec2-user "$VENV_DIR"

runuser -u ec2-user -- \
    python3 -m venv --clear "$VENV_DIR"

runuser -u ec2-user -- \
    "$VENV_DIR/bin/python" -m pip install \
    --upgrade pip setuptools wheel

echo "Installing application requirements..."

runuser -u ec2-user -- \
    "$VENV_DIR/bin/python" -m pip install \
    -r "$APP_DIR/requirements.txt"

runuser -u ec2-user -- \
    "$VENV_DIR/bin/python" -m pip check

runuser -u ec2-user -- \
    "$VENV_DIR/bin/python" -c \
    "from newspaper import Article; import streamlit"

echo "Configuring Systemd service..."

install -m 644 "$APP_DIR/innewss.service" \
    /etc/systemd/system/innewss.service

systemctl daemon-reload

echo "Installation completed."