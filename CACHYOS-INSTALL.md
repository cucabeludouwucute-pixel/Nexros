# Nexros 0.3.1 no CachyOS — AppImage e aplicação nativa

## Executar em modo de desenvolvimento

```fish
sudo pacman -S --needed \
  webkit2gtk-4.1 base-devel curl wget file openssl \
  appmenu-gtk-module libappindicator-gtk3 librsvg xdotool rustup
rustup default stable

npm install
npm run tauri:icon
npm run tauri:dev
```

## Compilar o AppImage x86_64

Na raiz do projeto:

```fish
bash scripts/build-appimage-cachyos.sh
```

O script instala as dependências do sistema, resolve as dependências npm, gera os ícones Tauri a partir do SVG e compila o pacote. O AppImage fica em:

`src-tauri/target/release/bundle/appimage/`

Para executar:

```fish
chmod +x src-tauri/target/release/bundle/appimage/*.AppImage
src-tauri/target/release/bundle/appimage/*.AppImage
```

## Gerar o APK universal no CachyOS

Instala JDK 17, Android SDK, Platform 35, Build Tools 35 e NDK 27.0.12077973. Define `JAVA_HOME` e `ANDROID_HOME`, depois executa:

```fish
set -gx JAVA_HOME /opt/android-studio/jbr
set -gx ANDROID_HOME $HOME/Android/Sdk
set -gx NDK_HOME $ANDROID_HOME/ndk/27.0.12077973
rustup target add aarch64-linux-android armv7-linux-androideabi i686-linux-android x86_64-linux-android
bash scripts/build-android-debug-apk.sh
```

Tauri gera o APK universal com os ABIs instalados se não for usada a opção `--split-per-abi`. Requer Android 7.0/API 24 ou superior. A seleção de pastas/workspace do agente desktop não está disponível na interface Android desta versão.

## Gerar o EXE Windows x64

No Windows 10/11, instala Node.js 22+, Rust stable e Visual Studio Build Tools com o workload **Desktop development with C++**. Abre PowerShell na raiz do projeto:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\build-windows-exe.ps1
```

Para gerar as três plataformas sem montar os três toolchains localmente, usa o workflow GitHub Actions descrito em `BUILD-ALL.md`.
