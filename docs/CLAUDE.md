# CLAUDE.md — LOGOS-OS / TESSERION Kernel

> **INSTRUÇÕES DE PROJETO** para o Claude Code. Este arquivo deve ficar na raiz do repositório `logos-os`, no diretório de trabalho aberto no Claude Code. Não é um mecanismo que obrigue toda instalação global do Claude a ler arquivos de outro projeto.

## Primeira ação em TODA sessão (obrigatória)

1. Abrir e ler `docs/PROJECT-STATUS.md`.
2. Ler **inteiramente** `docs/MASTER-ROADMAP.md`, incluindo gates, evidências e plano de fases.
3. Ler `README.md`, `docs/ARCHITECTURE.md`, `docs/ADR-001.md`, `docs/AI-CONTRACT.md` e `docs/SKILLS-INTEGRATION.md` conforme necessário.
4. Conferir `git status`, a fase ativa e a última autorização explícita registrada. Verificar a existência real de evidências antes de declarar tarefas feitas.
5. Consultar, quando disponíveis, as skills relevantes e autorizadas em `D:\DOC_SKILLS_CLAUDE_CODE`; não assumir que foram carregadas e não executar links/instalações sem aprovação.
6. Dizer ao usuário a fase atual, o objetivo e o que será testado, **antes de alterar código**.

## REGRA MAIS IMPORTANTE — APROVAÇÃO ENTRE FASES

**O agente só pode executar tarefas da fase atualmente autorizada.** Ao completar a fase, executar os testes e documentar as evidências. Então **PARE**. Atualize `docs/PROJECT-STATUS.md` com `AGUARDANDO_APROVACAO`, sem habilitar a fase seguinte, e pergunte:

> A fase PXX foi concluída e validada com as evidências apresentadas. Você autoriza iniciar a fase PYY?

**Aguarde uma resposta afirmativa e específica**. Uma instrução geral como “construa o OS até o fim” não substitui as aprovações individuais. Se houver dúvidas, testes falhos ou recusa, não avance. Não dispare subagentes ou tarefas da próxima fase antes da aprovação. Registre a aprovação e só depois mude o estado para `CONCLUIDA` e a fase ativa para PYY.

## Identidade e princípios

- Sistema operacional: **LOGOS-OS**. Kernel independente: **TESSERION Kernel**, em Rust.
- Empresa: **TESSERACODE-LABS**. Estética: fundo preto, detalhes brancos, azul elétrico e roxo/magenta neon, ondas de partículas.
- Não é distro Linux ou fork de kernel existente. Asterinas, Redox OS e Open Nexus OS são **referências**; não modificar repositórios externos ou copiar código sem revisão de licença e atribuição.
- Arquitetura proposta: microkernel modular x86_64/UEFI e userspace isolado. **KDE Plasma é futuro** e depende de pesquisa/portabilidade. IA opcional em userspace, desligada por padrão e sem poderes privilegiados automáticos.
- Preferir Rust `no_std` no kernel; explicar cada `unsafe` com `// SAFETY:` e invariantes. Testar builds em QEMU, nunca pressupor que compilação comprova boot.
- Não mexer em discos reais, EFI do host, dual boot, arquivos fora do projeto, configurações do sistema, nem instalar dependências ou ativar rede externa sem consentimento explícito. Nenhuma operação destrutiva sem autorização separada.
- Manter documentação, testes, hashes/logs, rastreabilidade e ADRs. Não inventar progresso nem afirmar versões lançadas sem evidência.

## Arquivos essenciais

- **Planejamento completo:** `docs/MASTER-ROADMAP.md`
- **Progresso e autorizações:** `docs/PROJECT-STATUS.md`
- **Arquitetura:** `docs/ARCHITECTURE.md` e `docs/ARCHITECTURE.drawio`
- **Skills:** `docs/SKILLS-INTEGRATION.md` (raiz Windows `D:\DOC_SKILLS_CLAUDE_CODE`)
- **Contrato de IA:** `docs/AI-CONTRACT.md`

## Mensagem obrigatória ao fim de cada fase

Exiba: fase, entregas reais, testes executados (comandos/resultado), evidências, pendências, próxima fase e pergunta de autorização. **Não comece a próxima fase antes de receber o “sim”.**
