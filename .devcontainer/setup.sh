#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
python3 .devcontainer/bridge.py guide
/usr/local/bin/python3 -m pip install --user --quiet saspy==5.104.0
java -version
