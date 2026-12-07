//! Constantes e lógica pura compartilhadas pelo TESSERION Kernel.
//!
//! Este crate é `no_std` e não contém `unsafe`. Ele é testado no host
//! com `cargo test -p tesserion-core`.

#![no_std]

/// Nome do sistema operacional.
pub const OS_NAME: &str = "LOGOS-OS";

/// Nome do kernel.
pub const KERNEL_NAME: &str = "TESSERION Kernel";

/// Linha de diagnóstico emitida no boot (a saída serial real é a fase P02).
pub const BOOT_BANNER: &str = "LOGOS-OS / TESSERION Kernel / boot OK";

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn banner_matches_roadmap_contract() {
        // O roadmap (P02) exige exatamente esta linha na porta serial.
        assert_eq!(BOOT_BANNER, "LOGOS-OS / TESSERION Kernel / boot OK");
    }

    #[test]
    fn banner_is_composed_of_os_and_kernel_names() {
        assert!(BOOT_BANNER.starts_with(OS_NAME));
        assert!(BOOT_BANNER.contains(KERNEL_NAME));
    }
}
