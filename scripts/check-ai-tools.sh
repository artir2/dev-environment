#!/usr/bin/env bash
set -euo pipefail

missing=0
for tool in codex gemini cursor-agent copilot claude; do
  if tool_path="$(command -v "$tool")"; then
    printf 'Available: %-14s %s\n' "$tool" "$tool_path"
  else
    printf 'Missing:   %s\n' "$tool"
    missing=$((missing + 1))
  fi
done
printf '\nAvailability only; authentication is not checked.\n'
if ((missing > 0)); then
  exit 1
fi
