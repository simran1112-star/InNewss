#!/bin/bash

set -euo pipefail

echo "Checking application health..."

for attempt in {1..15}
do
    if curl --fail --silent --max-time 3 \
        http://127.0.0.1:8501/_stcore/health \
        > /dev/null
    then
        echo "Application is healthy."
        exit 0
    fi

    echo "Waiting for application startup..."
    sleep 3
done

echo "Application health check failed."

journalctl -u innewss.service -n 30 --no-pager

exit 1