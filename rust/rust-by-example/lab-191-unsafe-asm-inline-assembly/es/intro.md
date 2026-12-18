# Introducción

En este laboratorio explorarás el ensamblado en línea de Rust mediante la macro `asm!`. Verás su uso básico, operandos de entrada y salida, salidas tardías, registros explícitos y alterados, operandos de símbolo y convenciones ABI, modificadores de plantilla de registro, direcciones de memoria, etiquetas y opciones que permiten optimizar el ensamblado.

Trabaja en un entorno x86-64 Linux con una versión estable reciente de Rust. Cada ejemplo es un programa completo e independiente. Guarda un bloque cada vez como `main.rs`. Ejecuta `rustc main.rs && ./main` y luego `rustc -O main.rs && ./main` para comparar las compilaciones. Si una aserción se cumple, no se imprime nada; los ejemplos que muestran un valor indican qué salida esperar.
