#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
bash .devcontainer/prepare-chat-agents.sh

npm install --global \
  --allow-scripts=@github/keytar,node-pty \
  @openai/codex \
  @github/copilot \
  @google/gemini-cli

bash setup.sh claude
curl -fsSL https://cursor.com/install | bash
