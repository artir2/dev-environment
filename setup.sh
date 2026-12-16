#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$HOME/.local/bin:$PATH"
export NPM_CONFIG_PREFIX="$HOME/.local"
mode=${1:-help}
case "$mode" in
  system)
    command -v apt-get >/dev/null || { echo 'Requires Debian or Ubuntu' >&2; exit 1; }
    mapfile -t packages < packages.txt
    admin=()
    if (( EUID != 0 )); then admin=(sudo); fi
    "${admin[@]}" apt-get update
    "${admin[@]}" apt-get install -y --no-install-recommends "${packages[@]}"
    ;;
  claude)
    if (( EUID == 0 )); then echo 'Run as your regular user' >&2; exit 1; fi
    if ! command -v claude >/dev/null; then
      npm install --global --prefix "$HOME/.local" --no-audit --no-fund \
        --allow-scripts=@anthropic-ai/claude-code @anthropic-ai/claude-code@2.1.348
    fi
    claude --version
    ;;
  user|agents|rojo|editor)
    if (( EUID == 0 )); then echo 'Run as your regular user' >&2; exit 1; fi
    mkdir -p "$HOME/.local/bin"
    case "$mode" in
      user)
        if ! node -v 2>/dev/null | grep -q '^v24\.' || ! command -v npm >/dev/null; then
          case "$(uname -m)" in
            x86_64) arch=x64 ;;
            aarch64) arch=arm64 ;;
            *) echo 'Install Node 24 and npm manually' >&2; exit 1 ;;
          esac
          tmp=$(mktemp -d)
          trap 'rm -rf -- "$tmp"' EXIT
          base=https://nodejs.org/dist/latest-v24.x
          curl -fsSL "$base/SHASUMS256.txt" -o "$tmp/sums"
          grep -E "  node-v24[.][0-9]+[.][0-9]+-linux-$arch[.]tar[.]xz$" "$tmp/sums" > "$tmp/check"
          archive=$(awk '{print $2}' "$tmp/check")
          curl -fsSL "$base/$archive" -o "$tmp/$archive"
          (cd "$tmp" && sha256sum -c check)
          dest="$HOME/.local/${archive%.tar.xz}"
          for tool in node npm npx; do
            path="$HOME/.local/bin/$tool"
            if [[ -e "$path" || -L "$path" ]]; then echo "Already exists: $path" >&2; exit 1; fi
          done
          mkdir "$dest"
          tar -xJf "$tmp/$archive" --strip-components=1 -C "$dest"
          for tool in node npm npx; do ln -s "$dest/bin/$tool" "$HOME/.local/bin/$tool"; done
        fi
        bash setup.sh claude
        echo 'Use export PATH="$HOME/.local/bin:$PATH" in your shell profile.'
        ;;
      agents) bash .devcontainer/setup-agent-clis.sh ;;
      editor)
        python3 -c 'import json; print(*json.load(open(".vscode/extensions.json"))["recommendations"], sep="\n")' |
          while read -r extension; do code --install-extension "$extension"; done
        ;;
      rojo)
        [[ "$(uname -m)" == x86_64 ]] || { echo 'Rojo installer requires Linux x86_64' >&2; exit 1; }
        tmp=$(mktemp -d)
        trap 'rm -rf -- "$tmp"' EXIT
        curl -fsSL https://github.com/rojo-rbx/rojo/releases/download/v7.6.1/rojo-7.6.1-linux-x86_64.zip -o "$tmp/rojo.zip"
        unzip -p "$tmp/rojo.zip" rojo > "$tmp/rojo"
        echo "f9995dc46d02b4d34159a6153ec952a4f13c503071f89aae6f2dacf6c6dd008c  $tmp/rojo" | sha256sum -c -
        install -m755 "$tmp/rojo" "$HOME/.local/bin/rojo"
        ;;
    esac
    ;;
  doctor)
    result=0
    for cmd in git ssh curl gcc g++ make gdb cmake python3 node npm unzip xz bwrap; do
      command -v "$cmd" || { echo "Missing $cmd"; result=1; }
    done
    claude --version || result=1
    node -v | grep -E '^v24\.' || { echo 'Expected Node 24'; result=1; }
    python3 -c 'import sys, venv; sys.exit(sys.version_info < (3, 9))' || result=1
    python3 -m pytest --version || result=1
    for cmd in rojo code codex gemini copilot cursor-agent; do
      command -v "$cmd" || echo "Optional tool absent: $cmd"
    done
    exit "$result"
    ;;
  *) echo 'Usage: bash setup.sh system|user|claude|agents|editor|rojo|doctor'; exit 2 ;;
esac
