# Nexros 0.3.1 — estado dos instaladores

| Plataforma | Alvo configurado | Estado |
|---|---|---|
| CachyOS/Linux | AppImage x86_64 | Aguarda execução do workflow |
| Windows | EXE NSIS x64, Windows 10/11 | Aguarda execução do workflow |
| Android | APK universal, API 24+, ARMv7/ARM64/x86/x86_64 | Aguarda execução do workflow e verificação das ABIs |

O repositório contém o código-fonte e o workflow de compilação. Nenhum binário deve ser anunciado como concluído antes de a compilação, a existência dos ficheiros e os testes mínimos serem confirmados. O APK automatizado é assinado pela chave debug do Gradle. Para uma release Android pública, configura uma keystore de release e guarda os respetivos segredos fora do repositório.
