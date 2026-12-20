#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
python3 .devcontainer/bridge.py attach
# New dev containers open the private port once. A manual start (including an
# existing lab that still has its original settings) also opens it in VS Code.
if [[ "${1:-}" != auto && "${CODESPACE_NAME:-}" =~ ^[a-z0-9][a-z0-9-]{0,54}[a-z0-9]$ ]]; then
  link="https://${CODESPACE_NAME}-8766.app.github.dev/"
  if [[ -S "${VSCODE_IPC_HOOK_CLI:-}" ]] && command -v code > /dev/null; then
    code --openExternal "$link" || true
  elif [[ -x "${BROWSER:-}" ]]; then
    "$BROWSER" "$link" || true
  fi
fi
