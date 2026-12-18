# Ensamblado en línea

En este paso ejecutarás programas pequeños con la macro `asm!`. El ensamblado y las convenciones de llamada de los ejemplos son específicos de x86-64 Linux. Antes de compilarlos, comprueba que `rustc -vV` indique un host x86-64 Linux. Otros destinos pueden tener nombres de registros, instrucciones o convenciones de llamada diferentes.

El ensamblado en línea permite insertar instrucciones en el código generado por el compilador. Si Rust normal expresa la misma operación, prefiérelo. Al usar ensamblado, eres responsable de describir correctamente todas las entradas, salidas, modificaciones de registros y efectos sobre la memoria.

## Uso básico

Empecemos con el ejemplo más sencillo:

```rust
fn main() {
    use std::arch::asm;

    unsafe {
        asm!("nop");
    }
}
```

Esto inserta una instrucción NOP (sin operación) en el ensamblado generado por el compilador. Ten en cuenta que todas las invocaciones de `asm!` deben estar dentro de un bloque `unsafe`, porque podrían insertar instrucciones arbitrarias y romper invariantes. Las instrucciones que se insertarán se indican como una cadena literal en el primer argumento de la macro `asm!`.

## Entradas y salidas

Insertar una instrucción que no hace nada resulta poco útil. Hagamos algo que opere con datos:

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

Esto escribe el valor `5` en la variable `x` de tipo `u64`. La cadena literal que especifica las instrucciones es en realidad una plantilla y sigue las mismas reglas que las cadenas de formato de Rust. Los argumentos que se insertan en la plantilla tienen una forma distinta. Primero se indica si la variable es una entrada o una salida del ensamblado en línea; aquí es una salida, declarada con `out`. También se indica el tipo de registro que espera el ensamblado. En este caso, `reg` solicita un registro de propósito general cualquiera. El compilador elige un registro adecuado para la plantilla y, al terminar el ensamblado, lee de él el valor de la variable.

Veamos otro ejemplo que también usa una entrada:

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

Este suma `5` a la entrada almacenada en `i` y escribe el resultado en `o`. Para ello, primero copia el valor de `i` a la salida y luego le suma `5`.

El ejemplo muestra varias cosas:

- `asm!` acepta varios argumentos de cadena de plantilla; cada uno se trata como una línea de ensamblado independiente, como si se unieran con saltos de línea. Así es más fácil dar formato al código.
- Las entradas se declaran con `in` en lugar de `out`.
- Se puede indicar el número o el nombre de un argumento, igual que en una cadena de formato. Esto resulta especialmente útil cuando se reutilizan argumentos. En ensamblado más complejo se recomienda, porque mejora la legibilidad y permite reordenar las instrucciones sin cambiar el orden de los argumentos.

Podemos refinar el ejemplo anterior para evitar la instrucción `mov`:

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

`inout` declara un argumento que es a la vez entrada y salida. A diferencia de declarar por separado una entrada y una salida, garantiza que ambas ocupen el mismo registro.

También se pueden usar variables distintas para las partes de entrada y de salida de un operando `inout`:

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

## Operandos de salida tardía

El compilador de Rust asigna los operandos de forma conservadora. Supone que una salida `out` puede escribirse en cualquier momento, así que no puede compartir ubicación con otro argumento. Para lograr un buen rendimiento, sin embargo, conviene usar el menor número posible de registros, de modo que no haya que guardarlos y volver a cargarlos alrededor del bloque de ensamblado. Rust ofrece el especificador `lateout` para una salida que solo se escribe después de consumir todas las entradas. También existe la variante `inlateout`.

Este ejemplo muestra por qué `inlateout` no se puede usar en modo `release` ni en otras compilaciones optimizadas:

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

El ejemplo es correcto tanto en compilaciones de depuración como en las optimizadas porque usa `inout`. El compilador puede asignar el mismo registro a las entradas iguales `b` y `c`, pero `a` necesita un registro distinto. La primera suma modifica `a` y la segunda todavía necesita el valor original de `c`. Si `a` usara `inlateout`, el compilador podría reutilizar para ella el registro de `c` y producir un resultado incorrecto.

En cambio, este ejemplo sí puede usar `inlateout`, porque la salida solo se modifica después de leer todos los registros de entrada:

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

Este fragmento sigue funcionando correctamente aunque `a` y `b` se asignen al mismo registro.

## Operandos de registro explícitos

Algunas instrucciones tienen operandos implícitos en registros fijos. También se puede indicar un registro explícito para mostrar una restricción. Aquí, `bswap` invierte los bytes de un valor de 32 bits almacenado en `eax`:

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

En una plantilla con un operando de registro explícito, escribe directamente el nombre del registro; no hay un marcador `{}`. Los operandos posicionales van antes de los operandos con nombre y de los explícitos. Los registros disponibles dependen del destino y de las restricciones del compilador.

Considera este ejemplo que usa la instrucción x86 `mul`:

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

Este usa `mul` para multiplicar dos entradas de 64 bits y obtener un resultado de 128 bits. El único operando explícito es un registro que recibe el valor de `a`. El segundo operando es implícito y debe estar en `rax`, donde se coloca `b`. Los 64 bits inferiores del resultado quedan en `rax` y se asignan a `lo`; los 64 bits superiores quedan en `rdx` y se asignan a `hi`. Por tanto, el par `rdx:rax` representa el resultado en orden alto:bajo.

## Registros alterados

En muchos casos, el ensamblado en línea modifica un estado que no se necesita como salida. Puede ser un registro temporal o un estado que las instrucciones cambian y que no hace falta examinar después. A este estado se le suele llamar «alterado» o clobbered. Hay que avisar al compilador, porque quizá deba guardar y restaurar esos valores alrededor del bloque de ensamblado.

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

En el ejemplo, `cpuid` lee el identificador del fabricante de la CPU. La instrucción escribe en `eax` el argumento `cpuid` máximo admitido y coloca el identificador del fabricante, como bytes ASCII, en `ebx`, `edx` y `ecx`, en ese orden.

Aunque nunca se lea `eax`, hay que indicar que se modificó para que el compilador pueda guardar cualquier valor previo. Se declara como salida usando `_` en lugar de un nombre de variable; esto descarta el valor de salida.

El código también evita la limitación de que LLVM reserva `ebx` y exige restaurar el valor original de `ebx`. LLVM supone que controla ese registro y que el valor de `ebx` debe restaurarse antes de salir del bloque de ensamblado. Por eso no se puede usar como entrada o salida explícita, salvo cuando el compilador lo asigna para satisfacer una clase de registro general (por ejemplo, `in(reg)`). Los operandos `reg` pueden ser peligrosos con registros reservados: sin advertirlo, una entrada o salida podría compartir ese registro y corromperse.

Para evitarlo, se usa `rdi` para apuntar al array de salida, se guarda `ebx` con `push`, se leen sus bytes en el array y se restaura con `pop`. La instrucción `push` guarda el registro y `pop` lo restaura; las operaciones `push` y `pop` usan el registro completo de 64 bits `rbx` para guardar todos sus bits. En destinos de 32 bits, en cambio, se usaría `ebx` en esas instrucciones.

También se puede usar una clase de registro general para obtener un registro temporal dentro del ensamblado:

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

## Operandos de símbolo y registros alterados por ABI

Por defecto, `asm!` supone que el código de ensamblado conserva el contenido de todos los registros que no se declaran como salida. El argumento `clobber_abi` de `asm!` indica al compilador que añada automáticamente los operandos de registros alterados que exige la convención de llamada ABI especificada. Todo registro que esa ABI no preserve por completo se considera alterado. Se pueden proporcionar varios argumentos `clobber_abi`; se añadirán las alteraciones de todas las ABI indicadas.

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

En x86-64 Linux, esta llamada pasa el argumento por `rdi` y lee el resultado por `rax`. La salida esperada es `arg = 21` y el valor devuelto es `42`. Otras plataformas pueden usar registros de argumentos diferentes.

## Modificadores de plantilla de registro

A veces se necesita controlar con precisión cómo se escribe el nombre de un registro insertado en la cadena de plantilla. Esto ocurre cuando el lenguaje de ensamblado de una arquitectura tiene varios nombres para el mismo registro, cada uno como una vista de una parte del registro, por ejemplo, los 32 bits inferiores de uno de 64 bits.

De forma predeterminada, el compilador elige el nombre que representa el tamaño completo del registro, como `rax` en x86-64 y `eax` en x86.

Este comportamiento se puede cambiar con modificadores en los operandos de la cadena de plantilla, igual que con las cadenas de formato:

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

En este ejemplo, la clase `reg_abcd` limita el asignador a los cuatro registros x86 heredados `ax`, `bx`, `cx` y `dx`, cuyos dos primeros bytes se pueden direccionar por separado.

Supongamos que el asignador elige `ax` para `x`. El modificador `h` genera el nombre del byte alto y `l` el del byte bajo. Por tanto, el ensamblado se expande como `mov ah, al` y copia el byte bajo del valor en el byte alto.

Si se usa un tipo de datos más pequeño, como `u16`, y se omiten los modificadores de plantilla, el compilador mostrará una advertencia y sugerirá el modificador adecuado.

## Operandos de dirección de memoria

Algunas instrucciones de ensamblado requieren operandos pasados mediante direcciones o ubicaciones de memoria. Debes usar la sintaxis de direcciones de memoria de la arquitectura destino. Por ejemplo, en x86/x86_64 con la sintaxis Intel, se rodean las entradas o salidas con `[]` para indicar que son operandos de memoria:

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

La dirección señala un `u64` válido durante toda la lectura. Los corchetes cargan el contenido de esa dirección. Como este ejemplo lee memoria, indicar `nomem` sería incorrecto.

## Etiquetas

Reutilizar una etiqueta con nombre, local o no, puede causar un error del ensamblador o del enlazador, o un comportamiento inesperado. Puede ocurrir de varias formas:

- Explícitamente: se usa una etiqueta más de una vez en un bloque `asm!` o en varios bloques.
- Implícitamente por inserción en línea: el compilador puede crear varias copias de un bloque `asm!`, por ejemplo, cuando inserta en varios lugares la función que lo contiene.
- Implícitamente por LTO: LTO puede colocar código de otros crates en la misma unidad de generación de código y, por tanto, incorporar etiquetas arbitrarias.

Por este motivo, dentro del ensamblado en línea solo se deben usar etiquetas locales **numéricas** del ensamblador GNU. Definir símbolos en el ensamblado puede provocar errores del ensamblador o del enlazador por definiciones de símbolos duplicadas.

Además, en x86 con la sintaxis Intel predeterminada, las etiquetas formadas únicamente por los dígitos `0` y `1` pueden confundirse con literales binarios. Por ejemplo, `0`, `11` y `101010` podrían interpretarse como valores binarios. `options(att_syntax)` elimina esa ambigüedad, pero cambia la sintaxis de todo el bloque `asm!`. Consulta la sección [Opciones](#opciones) al final para más información sobre `options`.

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

Este código decrementa de 10 a 3 el valor del registro `{0}`, luego suma 2 y guarda el resultado en `a`.

El ejemplo muestra dos aspectos:

- Un mismo número puede usarse como etiqueta varias veces dentro del mismo bloque en línea.
- Al referirse a una etiqueta numérica, por ejemplo como operando de una instrucción, se añade el sufijo `b` (hacia atrás) o `f` (hacia delante). Así se hace referencia a la etiqueta con ese número más cercana en la dirección indicada.

## Opciones

De forma predeterminada, un bloque de ensamblado en línea se trata como una llamada a una función FFI externa con una convención de llamada personalizada: puede leer y escribir memoria, tener efectos secundarios observables, etc. Sin embargo, a menudo conviene informar al compilador de lo que realmente hace el ensamblado para que pueda optimizar mejor.

Tomemos el ejemplo anterior de la instrucción `add`:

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

Las opciones se proporcionan como argumento final opcional de la macro `asm!`. Aquí se especifican tres:

- `pure` indica que el ensamblado no tiene efectos secundarios observables y que su salida depende solo de sus entradas. Esto permite al optimizador llamar menos veces al ensamblado o incluso eliminarlo por completo.
- `nomem` indica que el ensamblado no lee ni escribe memoria. Por defecto, el compilador supone que puede acceder a cualquier dirección de memoria accesible, por ejemplo, mediante un puntero pasado como operando o una variable global.
- `nostack` indica que el ensamblado no apila datos. Esto permite optimizaciones como la zona roja de pila en x86-64 para evitar ajustes del puntero de pila.

Estas opciones permiten optimizar mejor el código que usa `asm!`, por ejemplo, eliminando bloques `asm!` puros cuyas salidas no se necesitan.

Consulta la [referencia](https://doc.rust-lang.org/stable/reference/inline-assembly.html) para ver la lista completa de opciones disponibles y sus efectos.
