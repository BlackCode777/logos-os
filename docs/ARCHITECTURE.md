![Tesseracode Labs Neon Data Wave](../Tesseracode%20Labs%20Neon%20Data%20Wave.png)

# LOGOS-OS — System Architecture v0.1

**State:** proposed, unimplemented. **Target:** x86_64 UEFI/QEMU. **Style:** capability-oriented microkernel, Rust-first. **KDE:** long-term dependent milestone.

## Layered architecture

```mermaid
flowchart TB
    H[Hardware / QEMU: CPU, RAM, devices] --> F[UEFI firmware + selected bootloader]
    F --> K[LOGOS microkernel: arch, MMU, scheduler, IRQ, capabilities, IPC, syscalls]
    K <--> S[Userspace supervisor / init]
    S --> D[Userspace drivers and device manager]
    S --> V[VFS, storage and networking services]
    S --> A[Optional AI broker - disabled by default]
    S --> G[Graphics/input/compositor services]
    G --> P[Future KDE Plasma integration: Wayland/Qt/KWin/DBus/ABI ports]
    A --> L[Local inference provider adapter]
    A --> R[Remote provider adapter: consent + network policy]
    A --> Q[Policy engine: capabilities / audit / kill switch]
```

**Trust boundary:** only the microkernel runs at kernel privilege. Userspace clients access services via a versioned IPC ABI and narrowly scoped capabilities. The diagram is conceptual, not a current implementation.

## Main components

| Area | First responsibility | Safety invariant |
|---|---|---|
| Boot & arch | Accept verified boot information, serial log, configure CPU state | Validate all memory ranges and boot pointers |
| Memory | Map/unmap pages, physical allocator, per-process address spaces | No user mapping may permit kernel writes; W^X where applicable |
| Scheduler | Thread states, timer interrupt, context switch | No task gains privilege across switch |
| Capabilities | Per-process object handles with explicit rights | No implicit global handles |
| IPC | Synchronous messages, bounded queues and timeouts | Validate message length and ownership |
| Syscalls | Stable minimal ABI, typed error codes | Validate all user addresses/buffers |
| Init | Launch userspace services, restart/stop policies | Least privilege, no unrestricted debug access |
| Drivers | Enumerate devices and expose controlled interfaces | DMA/IOMMU considered before real hardware |
| VFS & storage | File I/O, durable metadata, block interface | Recovery and crash consistency planned/tested |
| Graphics | Start with serial, later framebuffer and input | No desktop dependency in initial boot path |
| AI broker | Local/remote providers and optional user interactions | Cannot run when disabled; every privileged action mediated |

## KDE strategy (explicitly NOT a near-term commitment)

Plasma requires a large porting program: supported POSIX interfaces, process/session services, Qt/KDE Frameworks, display server/compositor interface, KWin/Wayland or alternative, input, DRM/KMS-equivalent graphics, OpenGL/Vulkan software or hardware backend, D-Bus, audio, fonts, filesystems, package/build tools, and application integration. KDE exists on FreeBSD, but a new independent Rust OS has none of that compatibility for free. Build a small framebuffer compositor and assess porting prerequisites before attempting Plasma.

## AI-native but opt-in

- **Boot independent of AI**: kernel, init, shell, network and desktop work with broker absent.
- **User choice**: disabled (default), local provider, remote provider, or manually registered endpoint.
- **No embedded model in kernel**: inference runs as isolated userspace process.
- **Security**: consent per capability (read selected files, execute allowed tool), sandbox, timeouts, quotas, audit trails, revocation, explicit provider egress control, no secrets in prompts by default.
- **Implementation path**: stub broker + CLI configuration → local CPU model integration → remote adapter → GPU inference only after safe graphics/drivers and isolation maturity.
- **Emergency disable**: service stop revokes handles and prevents network requests; verified by tests.

## Milestones and acceptance

1. QEMU/UEFI boots into a Rust serial-print kernel and exits cleanly on test failure.
2. Memory and interrupt smoke tests pass with deterministic failures.
3. Two userspace tasks schedule and communicate through a validated IPC channel.
4. A basic shell reads files from a test filesystem.
5. A simple graphical display is rendered without KDE.
6. AI disabled mode starts no broker and makes no inference-network calls.
7. A KDE feasibility matrix tracks dependencies, missing APIs and measurable ports.

## Key unresolved decisions

1. Boot protocol and loader (research alternatives; do not assume one is selected).
2. Formal capability handle structure, revocation and IPC transport.
3. Executable ABI/ELF, libc/POSIX compatibility boundary.
4. Storage format and crash-consistency strategy.
5. Graphics acceleration and DRM-equivalent user/kernel APIs.
6. AI provider runtime and local inference resource footprint.
7. Upstream license compatibility for every externally adapted component.

See `ADR-001.md` for the initial rationale. Keep this document aligned with any approved architectural change.
