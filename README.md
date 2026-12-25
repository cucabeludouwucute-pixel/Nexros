# Nexros 0.3.1 — Local Multi-AI Agent

Aplicação desktop nativa e Android baseada em Tauri 2, com frontend local, workspace de projeto e conectores de modelos.

## Instaladores

O workflow [Build Nexros installers](.github/workflows/build-installers.yml) gera:

- **Android:** APK universal para Android 7.0/API 24+, com ARMv7, ARM64, x86 e x86_64;
- **Windows:** instalador NSIS `.exe` para Windows 10/11 x64;
- **Linux:** AppImage x86_64, incluindo CachyOS.

As compilações são iniciadas automaticamente em pushes para `main` e tags `v*`, ou manualmente no separador **Actions**. Cada job publica o instalador e o respetivo SHA-256 como artefactos do workflow. Os binários só devem ser considerados prontos depois de o workflow terminar com sucesso e os ficheiros serem verificados.

O APK automatizado é de debug e adequado para instalação/testes; para Google Play/distribuição pública, é necessária uma assinatura de release própria. O EXE não está assinado e o Windows poderá apresentar um aviso do SmartScreen.

## Desenvolvimento

Requisitos: Node.js 22+ e Rust stable. Para compilar localmente, instala também as dependências Tauri específicas do teu sistema.

Os três ficheiros de código de maior dimensão estão armazenados de forma comprimida em `source-parts/` e são reconstruídos automaticamente pelos scripts npm. Para os restaurar manualmente:

```bash
node scripts/restore-source.mjs
npm install
npm run tauri:icon
npm run tauri:dev
```

Frontend estático: `npm run build`.

## Arquitetura

- Tauri 2 para janela nativa e comandos locais.
- Rust para acesso ao workspace, leitura/pesquisa/escrita de ficheiros, pedidos HTTP aos fornecedores e execução de comandos solicitados pelo agente.
- JavaScript/CSS local; não precisa de alojamento web.
- Ollama pode servir modelos locais. Os modelos cloud contactam os endpoints dos respetivos fornecedores.

## Limitações Android

A versão Android partilha a interface e os conectores, mas a seleção de pastas/workspace e algumas operações do agente desktop não estão disponíveis nesta implementação mobile. Android requer API 24+ e um dos ABIs suportados; não existe compatibilidade literal com todos os equipamentos.

## Documentação

- [BUILD-ALL.md](BUILD-ALL.md) — compilar as três plataformas através do GitHub Actions ou localmente.
- [CACHYOS-INSTALL.md](CACHYOS-INSTALL.md) — instruções de instalação/compilação no CachyOS.
- [RELEASE-STATUS.md](RELEASE-STATUS.md) — estado atual dos artefactos.
