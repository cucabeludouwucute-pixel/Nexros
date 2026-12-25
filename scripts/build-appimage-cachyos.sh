#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$(realpath "$0")")/.."
export PATH="$HOME/.cargo/bin:$PATH"

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "Node.js e npm são necessários. Instala com: sudo pacman -S --needed nodejs npm" >&2
  exit 1
fi

if ! command -v cargo >/dev/null 2>&1; then
  if command -v rustup >/dev/null 2>&1; then
    rustup default stable
    export PATH="$HOME/.cargo/bin:$PATH"
  else
    echo "Rust não encontrado. Instala com: sudo pacman -S --needed rustup && rustup default stable" >&2
    exit 1
  fi
fi

sudo pacman -S --needed base-devel curl wget file openssl webkit2gtk-4.1 appmenu-gtk-module libappindicator-gtk3 librsvg xdotool

npm install --no-audit --no-fund
npm run tauri:icon
npm run tauri:build -- --bundles appimage

artifact_dir="src-tauri/target/release/bundle/appimage"
shopt -s nullglob
artifacts=("$artifact_dir"/*.AppImage)
if (( ${#artifacts[@]} == 0 )); then
  echo "Build terminou sem produzir um AppImage em $artifact_dir" >&2
  exit 1
fi
printf '\nAppImage criado:\n'
printf '  %s\n' "${artifacts[@]}"
