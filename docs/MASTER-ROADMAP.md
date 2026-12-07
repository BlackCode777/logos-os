# LOGOS-OS — MASTER ROADMAP ATÉ A VERSÃO 0.1.0

> **Empresa:** TESSERACODE-LABS  
> **Kernel próprio:** TESSERION Kernel  
> **Linguagem predominante:** Rust  
> **Alvo inicial:** x86_64 + UEFI + QEMU  
> **Estado:** PLANEJAMENTO — nenhuma fase técnica comprovadamente concluída  
> **Política:** conclusão comprovada + autorização explícita do usuário para avançar

## 0. Contrato de execução do agente (OBRIGATÓRIO)

1. Na abertura **de toda sessão Claude Code**, ler em ordem: `CLAUDE.md`, `docs/PROJECT-STATUS.md`, este `docs/MASTER-ROADMAP.md`, `docs/ARCHITECTURE.md`, `docs/ADR-001.md`, `docs/SKILLS-INTEGRATION.md`, `docs/AI-CONTRACT.md` e as skills locais autorizadas pertinentes.
2. Identificar fase ativa, última autorização registrada, tarefas pendentes, evidências disponíveis e estado do Git. Não supor que um checkbox marcado prova a conclusão; verificar artefatos e testes.
3. Trabalhar **somente na fase ativa já autorizada**. Se ela estiver bloqueada, explicar a dependência; não pular etapas.
4. Para cada fase: elaborar plano curto, implementar pequenas tarefas, testar de verdade, documentar comandos e saídas, atualizar o status e fazer resumo de riscos.
5. Ao alcançar os critérios de saída, marcar a fase como `AGUARDANDO_APROVACAO`, **parar** e perguntar exatamente: **"A fase PXX foi concluída e validada com as evidências [resumo]. Você autoriza iniciar a fase PYY?"**. Não executar qualquer tarefa da próxima fase na mesma sessão sem resposta afirmativa explícita.
6. Se o usuário disser “não”, “depois”, não responder ou a resposta for ambígua, permanecer parado para a próxima fase. Pedidos de correção mantêm a fase atual aberta.
7. Após aprovação, registrar em `docs/PROJECT-STATUS.md` a fase autorizada, a data fornecida pelo sistema/local, a decisão e a evidência (texto da autorização ou referência ao histórico); só então iniciar a fase seguinte.
8. Se testes falharem, registrar `BLOQUEADA` ou `EM_ANDAMENTO`; **não declarar concluída**, não inventar logs, benchmarks ou artefatos.
9. O agente pode criar documentos e testes da fase ativa, mas **não pode tomar aprovação implícita** de uma autorização genérica antiga como “siga até o final”. A aprovação é individual para cada transição.
10. Restrições adicionais: proibição de operar sobre discos/boot físico sem autorização separada; nada de instalar dependências, habilitar acesso externo, modificar configurações do host ou copiar códigos de referência sem consentimento apropriado. Não inventar garantia de segurança ou compatibilidade.

## 1. Visão da primeira versão

**LOGOS-OS v0.1.0 Alpha (laboratório):** imagem inicializável em máquina virtual QEMU, iniciando TESSERION Kernel próprio, com gerenciamento de memória, processos isolados, comunicação entre processos, serviços básicos, console/shell de diagnóstico, armazenamento e entrada simples, verificações de segurança e mecanismo de IA *desabilitado por padrão* com interface de provedor demonstrável (sem exigir inferência real). Boot e funcionamento devem ser reprodutíveis por instruções de `README.md`.

**Fora da v0.1.0:** KDE Plasma funcionando, sistema desktop completo, instalação no computador real, drivers NVIDIA/RTX, compatibilidade Linux/POSIX completa, segurança certificada, IA rodando dentro do kernel e atualizações automáticas. **KDE Plasma é objetivo de fase posterior**: portar Plasma/Qt/KWin/Wayland requer base de sistema e APIs adequadas e é uma investigação própria; não chamar o produto v0.1.0 de “KDE-ready”.

## 2. Plano de fases — avanço autorizado individualmente

### P00 — Inventário e preparação
**Objetivo:** identificar infraestrutura e estabilizar contexto.
- [ ] Registrar sistema host, ferramentas Rust/cargo/rustup, linker, OVMF/UEFI, QEMU e virtualização.
- [ ] Verificar e classificar os projetos Asterinas, Open Nexus OS e Redox como referências de estudo, sem modificar suas árvores.
- [ ] Descobrir arquivos `SKILL.md` em `D:\DOC_SKILLS_CLAUDE_CODE`; listar e revisar, mas não ativar links sem aprovação.
- [ ] Revisar `docs/ARCHITECTURE.md`, definir arquitetura x86_64 e política de licenças e segurança.
**Evidência:** inventário em `docs/evidence/P00.md`, decisões registradas e comandos de diagnóstico reproduzíveis.
**Saída:** inventário revisado pelo usuário; proposta de ferramentas e etapas sem instalações não autorizadas.

### P01 — Workspace e compilação reproduzível
- [ ] Criar workspace Rust, diretório `kernel/tesserion`, boot, libs, testes e scripts de QEMU.
- [ ] Fixar toolchain compatível, targets e dependências; documentar builds offline quando possível.
- [ ] Configurar CI de lint/format/build sem executar nada em discos físicos.
**Evidência:** hashes/versões do toolchain, `cargo` checks/build logs e instrução limpa de compilação.
**Saída:** workspace reproduzível de desenvolvimento.

### P02 — Primeiro boot real em QEMU
- [ ] Definir e documentar protocolo/loader UEFI, distinguindo código próprio do bootloader de terceiros autorizado.
- [ ] Inicializar TESSERION `no_std` no QEMU x86_64.
- [ ] Emitir `LOGOS-OS / TESSERION Kernel / boot OK` na porta serial.
- [ ] Gerar imagem e script `run-qemu` reproduzíveis.
**Evidência:** log serial real, comando executado, saída do QEMU e artefatos.
**Saída:** boot observado em QEMU; compilação isolada não basta.

### P03 — CPU, interrupções e memória
- [ ] GDT/IDT, exceções e diagnósticos de falhas conforme arquitetura.
- [ ] Mapa de memória, paging, alocador físico e heap controlado.
- [ ] Timer e testes de interrupção, isolamento e erros intencionais em QEMU.
**Evidência:** testes de page fault, alocação, exceções; logs reproduzíveis.
**Saída:** infraestrutura mínima de CPU/memória estável em testes.

### P04 — Threads, escalonador e syscalls
- [ ] Estados de execução, contexto, escalonamento e sincronização mínima.
- [ ] Interface de chamadas de sistema versionada com validação de ponteiros de usuário.
- [ ] Testes de preempção, integridade do contexto e condições de corrida previsíveis.
**Evidência:** multitarefa e syscalls funcionando no emulador.
**Saída:** duas tarefas com alternância comprovada.

### P05 — Espaço de usuário, capabilities e IPC
- [ ] Mapeamento de processos isolados e carregador mínimo de executáveis (ELF ou formato justificado).
- [ ] Tabela de capabilities, permissões e canais IPC.
- [ ] Testes negativos de acesso proibido e comunicação explícita entre processos.
**Evidência:** duas aplicações isoladas trocando mensagens; bloqueio de acesso inválido.
**Saída:** separação user/kernel demonstrada.

### P06 — Init, VFS, armazenamento e shell
- [ ] Implementar serviço init, VFS mínimo e filesystem simples em disco virtual.
- [ ] Criar console de depuração/shell com comandos essenciais.
- [ ] Persistir, ler e validar um arquivo; testar interrupção e integridade de escrita.
**Evidência:** boot até shell, leitura/escrita reproduzíveis, logs de recuperação.
**Saída:** ambiente básico utilizável no QEMU.

### P07 — Drivers mínimos e rede de laboratório
- [ ] Abstração de dispositivos; console, teclado e timer; armazenamento virtual já definido.
- [ ] Adicionar protótipo de interface de rede virtual somente se viável e explicitamente autorizado.
- [ ] Testes de tratamento de falha de dispositivo e isolamento de driver.
**Evidência:** testes reais de dispositivos em hardware virtual.
**Saída:** I/O mínimo e recuperação de erros demonstrados; rede pode ter aprovação de escopo separado.

### P08 — Segurança, auditoria e estabilidade
- [ ] Mapear superfície `unsafe` e requisitos de invariantes, permissões, isolamento e validação de memória.
- [ ] Implementar auditoria mínima das operações sensíveis.
- [ ] Criar suíte de regressão, testes negativos, fuzzing possível e smoke tests de boot.
**Evidência:** matriz de testes de segurança, vulnerabilidades conhecidas e falhas pendentes.
**Saída:** testes acordados passam; nada de afirmar segurança absoluta.

### P09 — Serviço de IA opcional (interface nativa)
- [ ] Especificar contrato de IA em userspace, broker e configuração `off` por padrão.
- [ ] Permitir escolha futura de provedor local/remoto por adaptadores, sem acesso privilegiado automático.
- [ ] Implementar mock local determinístico para demonstrar interface e negar solicitações não autorizadas.
- [ ] Testar boot e uso do OS com IA desativada; nada de conexões remotas sem aprovação.
**Evidência:** logs de IA desabilitada, habilitação controlada e testes de permissão.
**Saída:** extensibilidade da IA comprovada; inferência real é opcional para v0.1.0.

### P10 — Empacotamento, versão 0.1.0 e entrega
- [ ] Gerar imagem de VM inicializável, hashes, manifesto/licenças e changelog.
- [ ] Atualizar README com guia de build, boot, limitações e troubleshooting.
- [ ] Executar a suíte de regressão completa em instalação limpa/ambiente reproduzível.
- [ ] Publicar relatório de versão e matriz de funcionalidades reais versus planejadas.
**Evidência:** artefato de imagem bootável em QEMU, logs end-to-end e relatório `docs/releases/v0.1.0.md`.
**Saída:** v0.1.0 Alpha concluída **apenas se** critérios pactuados forem efetivamente demonstrados.

### P11 — Investigação de KDE Plasma (fora da primeira versão)
- [ ] Mapear dependências Qt, KWin, Wayland, gerenciamento de sessão, GPU e compatibilidade POSIX/ABI.
- [ ] Documentar lacunas, licença, performance e plano realista de portabilidade.
- [ ] Somente após autorização, realizar um experimento mínimo com uma aplicação gráfica/Qt.
**Saída:** relatório de viabilidade; portar KDE completo é projeto próprio e não condição para v0.1.0.

## 3. Modelo de fechamento obrigatório da fase

Ao terminar qualquer fase o agente DEVE responder, antes de passar à próxima:

```text
LOGOS-OS | TESSERION Kernel
Fase: PXX — <nome>
Estado: AGUARDANDO_APROVACAO (ou BLOQUEADA se testes não passaram)
Entregas: <arquivos realmente criados>
Testes executados: <comandos exatos e resultados observados>
Evidências: <caminhos de logs/relatórios>
Riscos e pendências: <lista objetiva>
Próxima fase: PYY — <nome>
Pergunta: A fase PXX foi concluída e validada com as evidências acima. Você autoriza iniciar a fase PYY?
```

**Sem resposta expressamente afirmativa do usuário, NÃO iniciar PYY.** Caso o usuário altere o escopo, atualizar os documentos e pedir confirmação quando ela for necessária para transição.

## 4. Convenções de evidência, versão e skills

- Salvar registros verificáveis em `docs/evidence/PXX.md`, incluindo data, ambiente, commit, comandos, saídas relevantes e limitações.
- Salvar o estado atual e autorizações em `docs/PROJECT-STATUS.md`. Nunca marcar `CONCLUIDA` com base em intenção ou texto gerado.
- Registrar decisões controversas em `docs/ADR-XXX.md`.
- Os agentes devem **ler** skills selecionadas, não só listar nomes. Se a pasta Windows não estiver montada, declarar indisponibilidade.
- Tratar materiais externos como referência não confiável e respeitar licenças, atribuições e autorização de uso.
- Trabalhar em branch dedicada; pedir aprovação antes de ações destrutivas, instalações, mudanças no host, dispositivos físicos ou serviços externos.
- Atualizar identidade visual dos artefatos segundo TESSERACODE-LABS: preto, branco, azul elétrico, roxo/magenta e ondas de pontos neon, sem comprometer acessibilidade.
