# Assembly inline

Nesta etapa, você executará pequenos programas usando a macro `asm!`. O assembly e as convenções de chamada abaixo são específicos do Linux x86-64. Antes de compilar os exemplos, confira se `rustc -vV` informa um host x86-64 Linux. Outros destinos podem usar nomes de registradores, instruções ou convenções de chamada diferentes.

O assembly inline permite incorporar instruções ao código gerado pelo compilador. Prefira Rust convencional quando ele expressar a mesma operação. Ao usar assembly, você é responsável por descrever corretamente todas as entradas, saídas, alterações de registradores e efeitos na memória.

## Uso básico

Vamos começar com o exemplo mais simples possível:

```rust
fn main() {
    use std::arch::asm;

    unsafe {
        asm!("nop");
    }
}
```

Isso insere uma instrução NOP (sem operação) no assembly gerado pelo compilador. Todas as chamadas de `asm!` precisam estar dentro de um bloco `unsafe`, pois podem inserir instruções arbitrárias e violar invariantes. As instruções a inserir são listadas como uma string literal no primeiro argumento da macro `asm!`.

## Entradas e saídas

Inserir uma instrução que não faz nada é pouco interessante. Vamos executar uma operação que realmente atua sobre dados:

```rust
fn main() {
    use std::arch::asm;

    let x: u64;
    unsafe {
        asm!("mov {}, 5", out(reg) x);
    }
    assert_eq!(x, 5);
}
```

Esse código grava o valor `5` na variável `u64` `x`. A string literal usada para especificar as instruções é, na verdade, uma string de modelo, sujeita às mesmas regras das strings de formato de Rust. Os argumentos inseridos no modelo, porém, têm uma forma diferente. Primeiro, indicamos se a variável é uma entrada ou uma saída do assembly inline. Neste caso, é uma saída, indicada por `out`. Também especificamos o tipo de registrador esperado pela instrução. Aqui, usamos um registrador de uso geral arbitrário com `reg`. O compilador escolhe um registrador adequado para inserir no modelo e, após a execução do assembly inline, lê o valor a partir dele.

Veja outro exemplo, agora com uma entrada:

```rust
fn main() {
    use std::arch::asm;

    let i: u64 = 3;
    let o: u64;
    unsafe {
        asm!(
            "mov {0}, {1}",
            "add {0}, 5",
            out(reg) o,
            in(reg) i,
        );
    }
    assert_eq!(o, 8);
}
```

Esse exemplo soma `5` à entrada armazenada em `i` e grava o resultado em `o`. Primeiro, o assembly copia o valor de `i` para a saída e, depois, soma `5`.

O exemplo demonstra alguns pontos:

Primeiro, `asm!` aceita vários argumentos de string de modelo. Cada um é tratado como uma linha separada de assembly, como se as linhas fossem unidas por quebras de linha. Isso facilita a formatação do código de assembly.

Segundo, as entradas são declaradas com `in` em vez de `out`.

Terceiro, como em qualquer string de formato, é possível indicar o número ou o nome de um argumento. Isso é especialmente útil nos modelos de assembly inline, pois os argumentos costumam ser usados mais de uma vez. Em assembly inline mais complexo, essa abordagem geralmente é recomendada: ela melhora a legibilidade e permite reordenar as instruções sem alterar a ordem dos argumentos.

Podemos aprimorar o exemplo anterior e evitar a instrução `mov`:

```rust
fn main() {
    use std::arch::asm;

    let mut x: u64 = 3;
    unsafe {
        asm!("add {0}, 5", inout(reg) x);
    }
    assert_eq!(x, 8);
}
```

`inout` indica um argumento que é simultaneamente entrada e saída. Diferentemente de especificar a entrada e a saída separadamente, essa forma garante que ambas usem o mesmo registrador.

Também é possível especificar variáveis distintas para as partes de entrada e saída de um operando `inout`:

```rust
fn main() {
    use std::arch::asm;

    let x: u64 = 3;
    let y: u64;
    unsafe {
        asm!("add {0}, 5", inout(reg) x => y);
    }
    assert_eq!(y, 8);
}
```

## Operandos de saída tardia

O compilador Rust aloca operandos de forma conservadora. Ele considera que um `out` pode ser escrito a qualquer momento e, por isso, não pode compartilhar sua posição com outro argumento. Para obter o melhor desempenho, porém, é importante usar o menor número possível de registradores, evitando salvá-los e restaurá-los ao redor do bloco de assembly inline. Para isso, Rust oferece o especificador `lateout`, que pode ser usado para uma saída escrita somente depois que todas as entradas tiverem sido consumidas. Há também a variante `inlateout`.

Veja um exemplo em que não se pode usar `inlateout` no modo `release` ou em outras situações otimizadas:

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    let c: u64 = 4;
    unsafe {
        asm!(
            "add {0}, {1}",
            "add {0}, {2}",
            inout(reg) a,
            in(reg) b,
            in(reg) c,
        );
    }
    assert_eq!(a, 12);
}
```

O exemplo está correto tanto na compilação de depuração quanto na otimizada porque usa `inout`. O compilador pode compartilhar um registrador entre as entradas `b` e `c`, que têm o mesmo valor, mas `a` precisa de um registrador distinto. A primeira soma altera `a`, enquanto a segunda ainda precisa do valor original de `c`. Usar `inlateout` para `a` permitiria que o compilador reutilizasse o registrador de `c` e produzisse um resultado incorreto.

O exemplo a seguir pode usar `inlateout`, pois a saída só é modificada depois que todos os registradores de entrada são lidos:

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    unsafe {
        asm!("add {0}, {1}", inlateout(reg) a, in(reg) b);
    }
    assert_eq!(a, 8);
}
```

Como você pode ver, esse trecho de assembly continua correto mesmo que `a` e `b` sejam alocados no mesmo registrador.

## Operandos de registrador explícito

Algumas instruções usam operandos implícitos em registradores fixos. Também é possível escolher um registrador explícito para demonstrar uma restrição. Aqui, `bswap` inverte os bytes de um valor de 32 bits armazenado em `eax`.

```rust
fn main() {
    use std::arch::asm;

    let mut value: u32 = 0x12345678;
    unsafe {
        asm!("bswap eax", inout("eax") value);
    }
    assert_eq!(value, 0x78563412);
}
```

Em um operando de registrador explícito, escreva o nome do registrador diretamente no modelo, sem um marcador `{}`. Os operandos posicionais vêm antes dos operandos nomeados e explícitos. Os registradores disponíveis dependem do destino e das restrições do compilador.

Veja este exemplo com a instrução x86 `mul`:

```rust
fn main() {
    use std::arch::asm;

    fn mul(a: u64, b: u64) -> u128 {
        let lo: u64;
        let hi: u64;

        unsafe {
            asm!(
                // The x86 mul instruction takes rax as an implicit input and writes
                // the 128-bit result of the multiplication to rdx:rax (high:low).
                "mul {}",
                in(reg) a,
                inlateout("rax") b => lo,
                lateout("rdx") hi
            );
        }

        ((hi as u128) << 64) + lo as u128
    }
    assert_eq!(mul(u64::MAX, 2), u128::from(u64::MAX) * 2);
}
```

A instrução `mul` multiplica duas entradas de 64 bits e produz um resultado de 128 bits. O único operando explícito é um registrador, preenchido com a variável `a`. O segundo operando é implícito e precisa estar no registrador `rax`; ele recebe o valor de `b`. Os 64 bits inferiores do resultado ficam em `rax` e são copiados para `lo`. Os 64 bits superiores ficam em `rdx` e são copiados para `hi`. Portanto, `rdx:rax` representa a ordem alto:baixo.

## Registradores modificados

Em muitos casos, o assembly inline altera um estado que não é necessário como saída. Isso costuma ocorrer porque é preciso usar um registrador temporário ou porque as instruções alteram um estado que não será examinado. Esse estado é geralmente descrito como “modificado” (clobbered). É preciso informar isso ao compilador, que talvez precise salvar e restaurar esse estado ao redor do bloco de assembly inline.

```rust
use std::arch::asm;

fn main() {
    // three entries of four bytes each
    let mut name_buf = [0_u8; 12];
    // String is stored as ascii in ebx, edx, ecx in order
    // Because ebx is reserved, the asm needs to preserve the value of it.
    // So we push and pop it around the main asm.
    // 64 bit mode on 64 bit processors does not allow pushing/popping of
    // 32 bit registers (like ebx), so we have to use the extended rbx register instead.

    unsafe {
        asm!(
            "push rbx",
            "cpuid",
            "mov [rdi], ebx",
            "mov [rdi + 4], edx",
            "mov [rdi + 8], ecx",
            "pop rbx",
            // We use a pointer to an array for storing the values to simplify
            // the Rust code at the cost of a couple more asm instructions
            // This is more explicit with how the asm works however, as opposed
            // to explicit register outputs such as `out("ecx") val`
            // The *pointer itself* is only an input even though it's written behind
            in("rdi") name_buf.as_mut_ptr(),
            // select cpuid 0, also specify eax as clobbered
            inout("eax") 0 => _,
            // cpuid clobbers these registers too
            out("ecx") _,
            out("edx") _,
        );
    }

    let name = core::str::from_utf8(&name_buf).unwrap();
    println!("CPU Manufacturer ID: {}", name);
}
```

No exemplo acima, usamos a instrução `cpuid` para ler o ID do fabricante da CPU. Essa instrução grava em `eax` o maior argumento de `cpuid` aceito e grava em `ebx`, `edx` e `ecx` os bytes ASCII do ID do fabricante, nessa ordem.

Mesmo sem ler `eax`, precisamos informar ao compilador que o registrador foi alterado, para que ele possa salvar os valores que estavam nele antes do assembly. Fazemos isso declarando-o como saída e usando `_` no lugar do nome de uma variável, o que indica que o valor de saída será descartado.

Esse código também contorna a limitação de `ebx`, um registrador reservado pelo LLVM. Isso significa que o LLVM pressupõe ter controle total sobre ele e exige que seja restaurado ao estado original antes do fim do bloco de assembly. Por isso, ele não pode ser usado como entrada ou saída, exceto quando o compilador o utiliza para atender a uma classe geral de registradores (por exemplo, `in(reg)`). Assim, operandos `reg` podem ser perigosos com registradores reservados: sem perceber, poderíamos corromper uma entrada ou saída que compartilhe o mesmo registrador.

Para contornar essa limitação, usamos `rdi` para armazenar o ponteiro do array de saída, salvamos `ebx` com `push`, lemos o valor de `ebx` dentro do bloco de assembly e restauramos `ebx` ao estado original com `pop`. As instruções `push` e `pop` usam a versão completa de 64 bits, `rbx`, para salvar o registrador inteiro. Em destinos de 32 bits, o código usaria `ebx` em `push` e `pop`.

Também é possível usar uma classe geral de registradores para obter um registrador temporário para o código de assembly:

```rust
fn main() {
    use std::arch::asm;

    // Multiply x by 6 using shifts and adds
    let mut x: u64 = 4;
    unsafe {
        asm!(
            "mov {tmp}, {x}",
            "shl {tmp}, 1",
            "shl {x}, 2",
            "add {x}, {tmp}",
            x = inout(reg) x,
            tmp = out(reg) _,
        );
    }
    assert_eq!(x, 4 * 6);
}
```

## Operandos de símbolo e modificações de ABI

Por padrão, `asm!` pressupõe que o código de assembly preserva o conteúdo de qualquer registrador não especificado como saída. O argumento `clobber_abi` da macro `asm!` informa ao compilador que deve inserir automaticamente os operandos de registradores modificados exigidos pela ABI da convenção de chamada indicada. Todo registrador que a ABI não preserva por completo será tratado como modificado. É possível fornecer vários argumentos `clobber_abi`; nesse caso, são inseridos os operandos de todas as ABIs especificadas.

```rust
fn main() {
    use std::arch::asm;

    extern "C" fn foo(arg: i32) -> i32 {
        println!("arg = {}", arg);
        arg.wrapping_mul(2)
    }

    fn call_foo(arg: i32) -> i32 {
        unsafe {
            let result;
            asm!(
                "call {}",
                // Function pointer to call
                in(reg) foo as extern "C" fn(i32) -> i32,
                // 1st argument in rdi
                in("rdi") arg,
                // Return value in rax
                out("rax") result,
                // Mark all registers which are not preserved by the "C" calling
                // convention as clobbered.
                clobber_abi("C"),
            );
            result
        }
    }
    assert_eq!(call_foo(21), 42);
}
```

No Linux x86-64, essa chamada passa o argumento por `rdi` e lê o resultado em `rax`. Espere ver `arg = 21` e receber o valor `42`. Outras plataformas podem usar registradores de argumento diferentes.

## Modificadores de modelo de registrador

Em alguns casos, é preciso controlar com precisão como o nome de um registrador é formatado ao ser inserido na string de modelo. Isso é necessário quando a linguagem de assembly de uma arquitetura oferece vários nomes para o mesmo registrador, cada um representando uma parte dele, como os 32 bits inferiores de um registrador de 64 bits.

Por padrão, o compilador sempre escolhe o nome referente ao tamanho completo do registrador, como `rax` em x86-64 ou `eax` em x86.

É possível substituir esse comportamento usando modificadores nos operandos da string de modelo, assim como em strings de formato:

```rust
fn main() {
    use std::arch::asm;

    let mut x: u16 = 0xab;

    unsafe {
        asm!("mov {0:h}, {0:l}", inout(reg_abcd) x);
    }

    assert_eq!(x, 0xabab);
}
```

Neste exemplo, usamos a classe de registradores `reg_abcd` para limitar o alocador aos quatro registradores x86 legados (`ax`, `bx`, `cx`, `dx`), cujos dois primeiros bytes podem ser acessados separadamente.

Suponha que o alocador tenha escolhido o registrador `ax` para `x`. O modificador `h` gera o nome do byte superior desse registrador, enquanto `l` gera o nome do byte inferior. Assim, o código de assembly será expandido como `mov ah, al`, copiando o byte inferior do valor para o byte superior.

Se você usar um tipo de dado menor, como `u16`, em um operando e esquecer os modificadores de modelo, o compilador emitirá um aviso e sugerirá o modificador correto.

## Operandos de endereço de memória

Às vezes, uma instrução de assembly exige operandos transmitidos por endereços ou posições de memória. Você precisa usar manualmente a sintaxe de endereço de memória definida pela arquitetura de destino. Por exemplo, em x86/x86_64 com a sintaxe de assembly Intel, coloque entradas e saídas entre `[]` para indicar operandos de memória:

```rust
fn main() {
    use std::arch::asm;

    let value: u64 = 37;
    let copy: u64;
    unsafe {
        asm!(
            "mov {result}, [{address}]",
            address = in(reg) &value,
            result = out(reg) copy,
            options(readonly, nostack),
        );
    }
    assert_eq!(copy, 37);
}
```

O endereço aponta para um `u64` válido durante toda a leitura. Os colchetes carregam seu conteúdo. Como este exemplo lê a memória, `nomem` seria uma opção incorreta.

## Rótulos

Reutilizar um rótulo nomeado, local ou não, pode resultar em erro do assembler ou do linker, ou causar outros comportamentos inesperados. Isso pode acontecer de várias formas, inclusive:

- explicitamente: usar um rótulo mais de uma vez no mesmo bloco `asm!` ou em vários blocos;
- implicitamente por inlining: o compilador pode criar várias cópias de um bloco `asm!`, por exemplo, quando a função que o contém é incorporada em vários lugares;
- implicitamente por LTO: a LTO pode colocar código de outros crates na mesma unidade de geração de código e introduzir rótulos arbitrários.

Por isso, use somente rótulos numéricos locais do assembler GNU no assembly inline. Definir símbolos no código de assembly pode causar erros no assembler ou no linker devido a definições duplicadas.

Além disso, em x86 com a sintaxe Intel padrão, não use rótulos formados somente pelos dígitos `0` e `1`, como `0`, `11` ou `101010`: eles podem ser interpretados como números binários. A opção `options(att_syntax)` elimina essa ambiguidade, mas altera a sintaxe do bloco `asm!` inteiro. Consulte a seção final sobre `options`.

```rust
fn main() {
    use std::arch::asm;

    let a: u64;
    unsafe {
        asm!(
            "mov {0}, 10",
            "2:",
            "sub {0}, 1",
            "cmp {0}, 3",
            "jle 2f",
            "jmp 2b",
            "2:",
            "add {0}, 2",
            out(reg) a
        );
    }
    assert_eq!(a, 5);
}
```

Esse código decrementa de 10 até 3 o valor do registrador `{0}`, soma 2 e armazena o resultado em `a`.

O exemplo demonstra alguns pontos:

- Primeiro, o mesmo número pode ser usado como rótulo várias vezes no mesmo bloco inline.
- Segundo, ao usar um rótulo numérico como referência (por exemplo, como operando de uma instrução), acrescente os sufixos `b` (“para trás”) ou `f` (“para frente”) ao número. Assim, a referência aponta para o rótulo mais próximo definido com esse número na direção indicada.

## Opções

Por padrão, um bloco de assembly inline é tratado como uma chamada de função FFI externa com uma convenção de chamada personalizada: ele pode ler ou gravar memória e ter efeitos colaterais observáveis. Em muitos casos, porém, é útil fornecer mais informações ao compilador sobre o que o assembly faz para que ele possa otimizar melhor o código.

Vamos retomar o exemplo anterior com a instrução `add`:

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    unsafe {
        asm!(
            "add {0}, {1}",
            inlateout(reg) a, in(reg) b,
            options(pure, nomem, nostack),
        );
    }
    assert_eq!(a, 8);
}
```

As opções podem ser fornecidas como argumento final opcional da macro `asm!`. Aqui, especificamos três opções:

- `pure` significa que o código de assembly não tem efeitos colaterais observáveis e que sua saída depende apenas das entradas. Isso permite ao otimizador chamar o assembly inline menos vezes ou até removê-lo por completo.
- `nomem` significa que o código de assembly não lê nem grava memória. Por padrão, o compilador pressupõe que o assembly inline pode acessar qualquer endereço de memória disponível, por exemplo, por meio de um ponteiro fornecido como operando ou de uma variável global.
- `nostack` significa que o código de assembly não coloca dados na pilha. Isso permite otimizações como a zona vermelha da pilha em x86-64, evitando ajustes no ponteiro da pilha.

Essas opções ajudam o compilador a otimizar melhor o código que usa `asm!`, por exemplo, removendo blocos `asm!` puros cujas saídas não são necessárias.

Consulte a [referência](https://doc.rust-lang.org/stable/reference/inline-assembly.html) para ver a lista completa de opções disponíveis e seus efeitos.
