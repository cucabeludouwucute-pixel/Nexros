#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$(realpath "$0")")/.."

: "${ANDROID_HOME:=${ANDROID_SDK_ROOT:-}}"
if [[ -z "$ANDROID_HOME" || ! -d "$ANDROID_HOME" ]]; then
  echo "Define ANDROID_HOME para a pasta do Android SDK." >&2
  exit 1
fi
export ANDROID_HOME
export NDK_HOME="${NDK_HOME:-$ANDROID_HOME/ndk/27.0.12077973}"
export ANDROID_NDK_HOME="${ANDROID_NDK_HOME:-$NDK_HOME}"

for tool in node npm cargo java; do
  command -v "$tool" >/dev/null 2>&1 || { echo "Ferramenta necessária não encontrada: $tool" >&2; exit 1; }
done

if [[ ! -d "$NDK_HOME" ]]; then
  echo "NDK não encontrado em $NDK_HOME. Instala NDK 27.0.12077973 com sdkmanager." >&2
  exit 1
fi

if ! command -v cargo-ndk >/dev/null 2>&1; then
  cargo install cargo-ndk --locked
fi

# Build all four Android ABIs. The APK remains universal (no --split-per-abi).
rustup target add aarch64-linux-android armv7-linux-androideabi i686-linux-android x86_64-linux-android
npm install --no-audit --no-fund
npm run tauri:android:init
npm run tauri:icon
npm run tauri:android:build -- --debug --apk

artifact_dir="src-tauri/gen/android/app/build/outputs/apk"
mapfile -t apks < <(find "$artifact_dir" -type f -name '*.apk' -print 2>/dev/null)
if (( ${#apks[@]} == 0 )); then
  echo "Build terminou sem produzir APK em $artifact_dir" >&2
  exit 1
fi
printf '\nAPK(s) de teste criados (assinados com a chave debug do Gradle):\n'
printf '  %s\n' "${apks[@]}"
