#!/bin/sh
set -e

# Pre-modification: change load_from_env() to load_from_file() in server.py
# This allows loading config from file while still overriding with environment variables
if grep -q "Config.load_from_env()" /app/server.py; then
    sed -i 's/config = Config.load_from_env()/from pathlib import Path\nconfig = Config.load_from_file(\n    Path("\/etc\/holmes\/config\/custom_toolset.yaml"))/' /app/server.py
fi

# Execute the original command
exec "$@"
