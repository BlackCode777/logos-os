# HANDOFF — ponto de parada e próximos passos

> Documento de continuidade. Ao retomar, leia primeiro este arquivo, depois `docs/PROJECT-STATUS.md`.
> Última atualização: 2026-12-06 (fim de sessão, QEMU instalado com pendência).

## 1. Onde paramos

| Fase | Estado | Evidência |
|---|---|---|
| P00 — Inventário | CONCLUÍDA (aprovada pelo usuário) | `docs/evidence/P00.md` |
| P01 — Workspace e compilação | AGUARDANDO_APROVACAO (compilação verificada, boot não) | `docs/evidence/P01.md`, `docs/evidence/P01-check.log` |
| P02 — Primeiro boot em QEMU | BLOQUEADA: falta aprovação do usuário e o QEMU não executa ainda (ver seção 4) | — |

**Aprovação para P02: NÃO concedida.** Não iniciar P02 sem "sim" explícito do usuário.

## 2. Decisões já tomadas (não reabrir sem motivo)

- **Boot:** Limine, opção A (`docs/ADR-002.md`, status Aceito). Licença BSD-2-Clause confirmada em `COPYING` do ramo `master` de `Limine-Bootloader/Limine`.
- **Licença do código próprio:** MIT, arquivo `LICENSE` na raiz. Copyright "TESSERACODE-LABS" (titular a confirmar).
- **Versões definitivas de `README.md`, `AGENTS.md` e `CLAUDE.md`:** as da raiz de `logos-os-starter/`.
- **Toolchain:** Rust 1.93.0 fixado em `rust-toolchain.toml`, target `x86_64-unknown-none`.
- **Imagem `Tesseracode Labs Neon Data Wave.png`:** mantida na raiz (referenciada pelos banners). A cópia em `docs/` foi removida por ser idêntica.
- **Zip `logos-os-claude-roadmap.zip`:** apagado pelo usuário. Não procurar mais.

## 3. Estado do Git — BLOQUEADO (precisa de decisão do usuário)

- Repositório local em `logos-os-starter/`, branch `main`. Remoto `origin` → `https://github.com/BlackCode777/logos-os.git`.
- Existe **1 commit local** (`first commit`, `aedfa0a`), que contém somente `README.md`.
- **Push rejeitado** pelo GitHub com `GH007`: o commit expõe um e-mail privado no autor/committer. Nada foi enviado ao remoto.
- **Trabalho da P00 e P01 não está commitado.** O e-mail global do Git (`git config --global user.email`) é o privado; um commit novo o exporia de novo.

**Opções para destravar (escolher uma):**
- **A.** Em `https://github.com/settings/emails`, desmarcar "Block command line pushes that expose my email". Depois, `git push -u origin main`.
- **B.** Usar o endereço `noreply` do GitHub: `git config --local user.email "<ID>+<usuario>@users.noreply.github.com"`, reescrever o autor do commit local (`git commit --amend --reset-author`, ainda não publicado) e fazer o push. Não colocar e-mail pessoal em documentos ou requisições externas.

**Depois de destravar, na ordem:**
1. `git fetch origin` e `git log origin/main`. Se o remoto já tiver commits, integrar antes de empurrar (não sobrescrever sem perguntar).
2. Commitar o trabalho P00/P01 com mensagem convencional, por exemplo `feat(p01): workspace Rust no_std e verificação local`, terminando com `Co-Authored-By: Claude Haiku 5.5 <noreply@anthropic.com>`.
3. `git push -u origin main`.

## 4. QEMU — instalado, mas NÃO executa ainda

**Instalado:** `choco install qemu --version 2026.12.5` (pelo usuário, em 2026-12-06).
- Binário: `C:\Program Files\qemu\qemu-system-x86_64.exe` (não está no PATH do sistema nem desta sessão).
- Firmware UEFI x86_64 presente: `C:\Program Files\qemu\share\edk2-x86_64-code.fd` (3.653.632 bytes) e `share\firmware\60-edk2-x86_64.json`.
- SHA-256 do binário: `079305C9BA3E4638EF8C00112126FF732660B44ACA2E33B3DB0D603DD9D79997`.

**Problema encontrado:** `qemu-system-x86_64.exe --version` termina com `0xC0000135` (`STATUS_DLL_NOT_FOUND`). Varredura recursiva das importações mostrou que faltam duas DLLs de OpenSSL 3:
- `libcrypto-3-x64.dll`, importada por `libspice-server-1.dll` e `libu2f-emu-0.dll`
- `libssl-3-x64.dll`, importada por `libspice-server-1.dll`

Todas as outras dependências estão presentes. O pacote Chocolatey não declara essa dependência.

**Cópias existentes no sistema (não usadas):** `C:\Program Files\JOPDF\` e `%LOCALAPPDATA%\Programs\Anki\` têm DLLs homônimas. Não copiá-las: são de software de terceiros, sem origem verificada.

**Correção proposta (aguarda aprovação, exige terminal elevado):**
```powershell
choco install openssl -y
```
Depois, instalar as DLLs na pasta do QEMU ou adicionar o diretório `bin` do OpenSSL ao PATH, e repetir `qemu-system-x86_64.exe --version`. Qualquer uma das duas opções altera o sistema e depende de aprovação.

## 5. Próximos passos da P02 (quando for autorizada)

Pré-requisitos: QEMU executando (seção 4) e "sim" do usuário para iniciar P02.

1. Obter o Limine na versão a fixar (conferir `COPYING` da tag escolhida antes de baixar) e registrar o hash em `docs/evidence/P02.md`.
2. Adicionar um linker script ao kernel, com endereço base definido. Hoje o binário sai como `ET_DYN` (position-independent), o que não é adequado ao Limine sem ajuste.
3. Emitir `LOGOS-OS / TESSERION Kernel / boot OK` pela porta serial COM1 (0x3F8), com `unsafe` documentado por `// SAFETY:`.
4. Gerar imagem bootável (ISO com Limine) em `target/`, nunca em disco real.
5. Completar `scripts/run-qemu.ps1`: hoje só checa o PATH, então deve também procurar em `C:\Program Files\qemu`. Incluir o comando real de boot com `-serial` para capturar o log.
6. Registrar em `docs/evidence/P02.md` o comando, a saída serial real e o hash da imagem.

**Critério de saída (roadmap):** boot observado no QEMU, com log serial. Compilar sozinho não basta.

## 6. Riscos e pendências abertas

- **Git:** push bloqueado (seção 3). Trabalho sem commit.
- **QEMU:** DLLs OpenSSL faltando (seção 4).
- **Titular do copyright** do `LICENSE`: confirmar.
- **Hyper-V / Virtual Machine Platform:** não verificado (exige terminal elevado).
- **Hashes do toolchain:** versão fixada, hashes individuais dos pacotes do rustup não registrados.
- **CI:** inexistente; depende do remoto Git funcionando.
- **Cópias antigas em `docs/logos-os/`** (`README.md`, `AGENTS.md`) e `docs/CLAUDE.md`: não são autoritativas. Ainda existem no disco; o usuário decidirá se devem ser removidas.
- **Log `P01-check.log`:** a última linha tem caracteres corrompidos por codificação. Não afeta o conteúdo verificado.

## 7. Como retomar (comandos)

```powershell
cd D:\PROGRAMACAO\04-BUILD-SYSTEM-OS\logos-os\logos-os-starter
powershell -ExecutionPolicy Bypass -File scripts\check.ps1   # deve terminar com EXIT=0
git status
git log --oneline
& 'C:\Program Files\qemu\qemu-system-x86_64.exe' --version    # deve falhar até resolver a seção 4
```
