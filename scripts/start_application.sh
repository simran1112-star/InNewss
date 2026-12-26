#!/bin/bash

set -euo pipefail

echo "Starting InNewss application..."

systemctl enable innewss.service

systemctl restart innewss.service

systemctl is-active --quiet innewss.service

echo "Application started."