![Tesseracode Labs Neon Data Wave](../Tesseracode%20Labs%20Neon%20Data%20Wave.png)

# Native AI subsystem — proposed interface contract

AI is optional. **Disabled is the default and must not start AI processes, collect prompts, or contact providers.** AI clients never invoke kernel interfaces directly beyond ordinary userspace capabilities.

## Abstract userspace interfaces

- `AiBroker.list_providers()` — discover locally configured providers (without network probing by default)
- `AiBroker.enable(provider_id, consent)` — require interactive user authorization
- `AiBroker.disable()` — stop broker, revoke scoped handles, cancel jobs
- `AiBroker.complete(prompt, scope, limits)` — apply permissions, data classification and audit
- `CapabilityBroker.request(subject, resource, action, ttl)` — deny by default
- `Audit.append(action_metadata)` — no raw sensitive prompts unless specifically authorized

These are **design concepts**, not implemented API calls.

## Provider types

1. **Local:** CPU-only first; GPU acceleration later when safely supported.
2. **Remote:** user-entered HTTPS endpoint; credentials in a secure userspace vault; explicit outbound network permissions.
3. **Third party plugin:** signed/verified plugin metadata and confinement; no kernel module required.

## Threats to test

Prompt injection, exfiltration, cross-user file access, unauthorized command execution, resource exhaustion, provider compromise, accidentally persistent service after disable, and secret leakage through logs.
