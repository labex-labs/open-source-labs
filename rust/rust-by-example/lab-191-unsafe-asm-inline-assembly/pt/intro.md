# Introdução

Neste laboratório, vamos explorar o uso de assembly inline em Rust com a macro `asm!`. Vamos abordar o uso básico de assembly inline, entradas e saídas, operandos de saída tardia, operandos de registrador explícito, registradores modificados, operandos de símbolo e modificações de ABI, modificadores de modelo de registrador, operandos de endereço de memória, rótulos e opções para otimizar o código de assembly.

Use um ambiente Linux x86-64 com uma versão estável recente do compilador Rust. Cada exemplo é um programa completo e independente. Salve um bloco por vez como `main.rs`. Execute `rustc main.rs && ./main` e, em seguida, `rustc -O main.rs && ./main` para comparar as duas compilações. Uma asserção bem-sucedida não imprime nada. Os exemplos que exibem um valor indicam o que você deve esperar.
