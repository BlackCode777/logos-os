# LOGOS-OS — PROJECT STATUS

> Estado inicial criado em 2026-12-06. Este registro não comprova execução técnica.

| Campo | Valor |
|---|---|
| Projeto | LOGOS-OS |
| Kernel | TESSERION Kernel |
| Versão pretendida | 0.1.0 Alpha |
| Fase ativa | P01 — Workspace e compilação reproduzível |
| Situação da fase | AGUARDANDO_APROVACAO (compilação local reproduzível; boot não verificado; ver `docs/evidence/P01.md`) |
| Autorização para P00 | Concedida pelo usuário em 2026-12-06 |
| Autorização para P01 | Concedida pelo usuário em 2026-12-06 ("Podemos dar seguimento ao passo P01") |
| Próxima fase | P02 — Primeiro boot real em QEMU (Limine, já aprovado em ADR-002; QEMU ainda não instalado) |
| Autorização para avançar | NÃO CONCEDIDA para P02 |
| Último teste comprovado | `scripts/check.ps1`: fmt, clippy, 2 testes do core (passed) e build bare-metal, EXIT=0 (ver `docs/evidence/P01.md`). Boot não testado. |
| Último artefato compilado | `target/x86_64-unknown-none/debug/tesserion`, SHA-256 `9324522c…` |
| Evidências | `docs/evidence/P00.md`, `docs/evidence/P01.md`, `docs/evidence/P01-check.log` |
| Git | Repositório local criado, 1 commit (`first commit`, só README). Push para `origin` bloqueado (GH007: e-mail privado). P00/P01 sem commit. Ver `docs/HANDOFF.md`, seção 3. |
| QEMU | Instalado (`choco install qemu --version 2026.12.5`, em `C:\Program Files\qemu`), mas não executa: faltam `libcrypto-3-x64.dll` e `libssl-3-x64.dll` (0xC0000135). Correção proposta: `choco install openssl` (aguarda aprovação). Ver `docs/HANDOFF.md`, seção 4. |
| Continuidade | Ponto de parada e próximos passos: `docs/HANDOFF.md` |

## Log de decisões/aprovações

| Data | Origem | Decisão | Evidência |
|---|---|---|---|
| 2026-12-06 | Conversa de planejamento | Nome LOGOS-OS, kernel TESSERION, roadmap com autorização fase a fase | Instruções do usuário na conversa |
| 2026-12-06 | Usuário, na conversa | Autorizada a execução da P00 (somente leitura e documentação, sem instalações). Autorizada a unificação de cópias idênticas e a exclusão do zip de roadmap (já descompactado pelo usuário; não localizado no momento da verificação) | Mensagem do usuário: "Eu autorizo a gente começar a fase P00" |
| 2026-12-06 | Execução da P00 | Duplicatas idênticas removidas com verificação por SHA-256; `README.md`, `AGENTS.md` e `CLAUDE.md` divergentes mantidos e pendentes de decisão | `docs/evidence/P00.md`, seção 7 |
| 2026-12-06 | Usuário, na conversa | Caminho de boot: opção A (Limine), ADR-002 aceito. Versões definitivas de `README.md`, `AGENTS.md` e `CLAUDE.md`: as da raiz do projeto. Licença do código próprio: MIT. Imagem da raiz mantida (é referenciada pelos banners) | Mensagem do usuário em 2026-12-06 |
| 2026-12-06 | Usuário, na conversa | Autorização para P01 | Mensagem: "Podemos dar seguimento ao passo P01" |

## Histórico de fases

| Fase | Estado | Evidência | Aprovação de avanço |
|---|---|---|---|
| P00 | CONCLUIDA (aprovação do usuário em 2026-12-06 para seguir à P01) | `docs/evidence/P00.md` | SIM (mensagem "Podemos dar seguimento ao passo P01") |
| P01 | AGUARDANDO_APROVACAO | `docs/evidence/P01.md`, `docs/evidence/P01-check.log` | NÃO (para P02) |
| P02 | BLOQUEADA_POR_GATE | — | NÃO |
| P03 | BLOQUEADA_POR_GATE | — | NÃO |
| P04 | BLOQUEADA_POR_GATE | — | NÃO |
| P05 | BLOQUEADA_POR_GATE | — | NÃO |
| P06 | BLOQUEADA_POR_GATE | — | NÃO |
| P07 | BLOQUEADA_POR_GATE | — | NÃO |
| P08 | BLOQUEADA_POR_GATE | — | NÃO |
| P09 | BLOQUEADA_POR_GATE | — | NÃO |
| P10 | BLOQUEADA_POR_GATE | — | NÃO |
| P11 | FORA_V0_1_0 | — | NÃO |

## Regras para atualizar

- Atualizar quando houver trabalho real ou decisão explícita, preservando histórico.
- Estados: `NAO_INICIADA`, `EM_ANDAMENTO`, `BLOQUEADA`, `AGUARDANDO_APROVACAO`, `CONCLUIDA`.
- `CONCLUIDA` exige evidência verificável; passar à seguinte exige autorização explícita adicional.
- Registrar comandos, resultados, referências a commits e aprovação de cada gate; nunca fabricar resultados.
