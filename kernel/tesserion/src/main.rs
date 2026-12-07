//! TESSERION Kernel — esqueleto da fase P01.
//!
//! Escopo desta fase: compilar para `x86_64-unknown-none` com `#![no_std]`.
//! Nenhuma saída serial, paginação ou interrupção existe ainda; isso é P02+.
//! Compilar não prova boot: o boot só é validado em QEMU (fase P02).

#![no_std]
#![no_main]

use core::panic::PanicInfo;

/// Ponto de entrada provisório. Ainda não é invocado por nenhum carregador.
///
/// Quando P02 introduzir o Limine, esta função será o alvo do protocolo de boot.
#[unsafe(no_mangle)]
pub extern "C" fn _start() -> ! {
    // Referencia a constante para garantir que o crate de núcleo é linkado.
    let _banner = tesserion_core::BOOT_BANNER;
    halt_forever()
}

/// Handler de pânico mínimo. Sem saída ainda: apenas para em loop.
#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    halt_forever()
}

fn halt_forever() -> ! {
    loop {
        core::hint::spin_loop();
    }
}
