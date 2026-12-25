# Nexros 0.3.1 — compilar os três instaladores

O repositório está configurado. Não é necessário criar outro repositório nem fazer `git init`.

## GitHub Actions (recomendado)

1. Abre o repositório Nexros no GitHub.
2. Entra no separador **Actions** e seleciona **Build Nexros installers**.
3. Clica em **Run workflow** para iniciar manualmente, ou faz push para `main` / cria uma tag `v0.3.1`.
4. Quando cada job terminar com sucesso, abre a execução e descarrega os artefactos correspondentes.

O workflow produz:

| Ficheiro | Alvo |
|---|---|
| `Nexros-0.3.1-Universal.apk` | Android 7.0/API 24+, ARMv7, ARM64, x86 e x86_64 |
| `Nexros-0.3.1-Setup.exe` | Windows 10/11 de 64 bits (x64), instalador NSIS |
| `Nexros-0.3.1-x86_64.AppImage` | CachyOS e outras distribuições Linux x86_64 compatíveis |

Cada instalador é acompanhado por um ficheiro `.sha256`. Os artefactos ficam disponíveis no GitHub Actions por 30 dias.

## Compilação local

Os ficheiros `src/main.js`, `src/style.css` e `src-tauri/src/main.rs` são reconstruídos dos blocos comprimidos em `source-parts/` pelo comando `node scripts/restore-source.mjs`. Os scripts npm e o workflow fazem essa restauração automaticamente.

### AppImage no CachyOS

Na raiz do projeto:

```bash
bash scripts/build-appimage-cachyos.sh
```

Resultado em `src-tauri/target/release/bundle/appimage/`.

### EXE no Windows 10/11 x64

Instala Node.js 22+, Rust stable e Visual Studio Build Tools com o workload **Desktop development with C++**. Abre PowerShell na raiz do projeto:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\build-windows-exe.ps1
```

Resultado em `src-tauri/target/release/bundle/nsis/`.

### APK universal Android

Instala JDK 17, Android SDK, Platform 35, Build Tools 35 e NDK 27.0.12077973. Define `ANDROID_HOME` para a pasta do SDK e executa:

```bash
bash scripts/build-android-debug-apk.sh
```

Tauri compila por defeito todas as arquiteturas Android suportadas e gera um APK universal, desde que os targets correspondentes estejam disponíveis. O script instala ARMv7, ARM64, x86 e x86_64. Não uses `--split-per-abi` para esta entrega. O APK debug usa a chave debug local do Gradle; para Google Play/distribuição pública, configura uma keystore de release própria.

## Compatibilidade e limitações

- O AppImage é x86_64. A compatibilidade depende das bibliotecas de sistema disponíveis na distribuição.
- O EXE é x64/MSVC e destina-se a Windows 10/11 de 64 bits.
- O APK contém os quatro ABIs indicados e requer Android 7.0/API 24 ou superior. A compatibilidade final também depende do fabricante e do WebView do sistema.
- No Android, a seleção de pastas/workspace e algumas funções do agente desktop não estão disponíveis nesta implementação mobile.
- Modelos cloud requerem ligação à Internet e credenciais dos respetivos fornecedores.
