# LOGOS-OS

> Kernel: **TESSERION Kernel**
> Operational plan: [`docs/MASTER-ROADMAP.md`](docs/MASTER-ROADMAP.md) · Status: [`docs/PROJECT-STATUS.md`](docs/PROJECT-STATUS.md)


> **Experimental, independent Rust operating system**  
> **TESSERACODE-LABS** · *Reason at the Core. Intelligence by Design.*  
> Status: **architecture proposal / not yet bootable** · 2026-12-06

## Vision

LOGOS-OS is a clean-room, from-scratch educational operating system written primarily in Rust. It will have its **own kernel**, process model, memory-management layer, IPC, device abstraction, system services, and executable loader. It is **not a Linux distribution**, not a fork of Asterinas, Redox, or Open Nexus, and will not reuse their kernels. Their published designs inform engineering choices, subject to individual licenses.

The long-term user experience targets **KDE Plasma**. This is an aspiration requiring a sizable compatibility and graphics porting effort; it is **not** an MVP dependency. KDE Plasma, Qt and portions of the userspace are not written in Rust; "Rust-first" applies to code authored by this project, not external desktop dependencies.

A native, **opt-in AI service** should eventually support local and third-party model providers, without requiring AI to boot, log in, or manage the computer. AI operates in unprivileged userspace with explicit permissions.

## Core principles

1. Design and write a new kernel; use references to learn, not to disguise another OS as our own.
2. Rust-first, `#![no_std]` for early kernel components. `unsafe` confined to reviewed hardware/architecture boundaries, with written invariants.
3. Explicit separation between kernel and userspace, with capability-aware IPC and least privilege.
4. Boot and validate in **QEMU** before any physical-device testing.
5. Keep AI **optional, replaceable, permissioned and auditable**; never give a model unrestricted kernel access.
6. Incremental deliverables: boot logs before process scheduling; shell before desktop; simple graphics before KDE.
7. Reproducible builds, tests, toolchain pinning, documented changes, and SBOM/license reviews.
8. Prefer independently authored components; review upstream licenses before adapting any implementation.

## Initial architectural decision (ADR-001)

**Architecture:** capability-oriented microkernel with minimal privileged functionality. Kernel scope: boot handoff, interrupt/exception handling, virtual memory, threads, scheduling, capability handles, IPC, and syscall dispatcher. Drivers, filesystems, network stack, AI runtime and GUI compositor are planned as userspace services where feasible. Some bootstrap functionality may initially remain in kernel and later move to userspace.

**Initial target:** x86_64 UEFI in QEMU with a version-pinned, audited bootloader/protocol. **No assumption that Asterinas/Open Nexus boot code runs unchanged**. RISC-V may be explored in a separate port later.

## Scope / stage gates

| Phase | Deliverable | Exit criterion |
|---|---|---|
| P0 — research & foundations | ADRs, repo, threat model, build scripts | Documented boot choice and reproducible toolchain |
| P1 — first boot | UEFI/bootloader loads Rust kernel; serial console | `LOGOS-OS boot OK` appears on QEMU serial output |
| P2 — kernel fundamentals | GDT/IDT, exceptions, paging, allocator, timer | Memory and exception tests in emulator |
| P3 — processes & IPC | Separate address spaces, scheduler, syscalls, IPC | Two userspace tasks exchange validated messages |
| P4 — basic userspace | Init, ELF loader, VFS, minimal shell, storage | Boot to shell and read/write test filesystem |
| P5 — hardware & security | Tested drivers, network prototype, isolation | Device I/O and negative permission tests |
| P6 — basic GUI | Framebuffer display, input, simple compositor | One graphical app window in QEMU |
| P7 — AI subsystem | Opt-in userspace broker; local/remote adapters | Disabled state has no running AI service; permitted requests audited |
| P8 — KDE feasibility | POSIX/ABI, graphics, Wayland/Qt/Plasma dependency inventory | Porting feasibility report and minimal Qt/KWin experiment |
| P9 — desktop & distribution | Installer, image, package story, Plasma port | Functional demo only after dependencies are satisfied |

**Non-goals for P1:** KDE, CUDA/RTX GPU acceleration, full POSIX/Linux ABI, general hardware support, AI inference in kernel, bootable physical USB installer, production security claims.

## Reference projects

- [Asterinas](https://github.com/asterinas/asterinas) — framekernel and OSTD/OSDK patterns; model for auditing `unsafe` boundaries.
- [Redox OS](https://github.com/redox-os/redox) — Rust microkernel, userspace service isolation and OS bootstrapping.
- [Open Nexus OS](https://github.com/open-nexus-OS/open-nexus-OS) — capability microkernel and RISC-V-first design. **Do not assume its code is directly portable to x86_64.**
- [KDE Plasma](https://kde.org/plasma-desktop/) — future desktop environment, subject to dependencies and licensing.

The three external repositories in `04 Build System OS` should remain separate research references. Do not alter them when bootstrapping LOGOS-OS.

## Proposed repository organization

```text
logos-os/
  README.md
  CLAUDE.md
  AGENTS.md
  Cargo.toml                    # future Rust workspace
  rust-toolchain.toml           # pin when implementation starts
  kernel/                       # no_std microkernel
    arch/x86_64/
    boot/
    memory/
    task/
    capability/
    ipc/
    syscall/
  crates/                       # ABI and shared no_std types
  userspace/
    init/
    services/                   # drivers, VFS, AI broker
    shell/
  graphics/                     # framebuffer/compositor experiments
  docs/
    ARCHITECTURE.md
    ARCHITECTURE.drawio
    ADR-001.md
    AI-CONTRACT.md
    SKILLS-INTEGRATION.md
  scripts/
    link-claude-skills.ps1
  skills/                        # linked/selected skills, not copied by default
  references/                    # notes, no automatic imported source
```

## Agent workflow

Read [`CLAUDE.md`](CLAUDE.md), then [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) and [`docs/SKILLS-INTEGRATION.md`](docs/SKILLS-INTEGRATION.md). Agents must inspect availability of local skills under `D:\DOC_SKILLS_CLAUDE_CODE`, **never claim to have loaded them unless actually read**, and request approval before overwriting configuration or executing privileged commands.

## Status

This starter contains **design documents and a Draw.io diagram**, not an implemented kernel or OS image. All components beyond these documents are planned.
