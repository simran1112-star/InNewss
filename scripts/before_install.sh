#!/bin/bash

set -euo pipefail

echo "Preparing application deployment..."

if systemctl cat innewss.service >/dev/null 2>&1; then
    systemctl stop innewss.service
fi

mkdir -p /opt/innewss/app

echo "Preparation completed."