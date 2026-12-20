#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
python3 .devcontainer/bridge.py guide
nohup python3 .devcontainer/bridge.py serve > "$HOME/.saslegend/bridge.log" 2>&1 < /dev/null &
