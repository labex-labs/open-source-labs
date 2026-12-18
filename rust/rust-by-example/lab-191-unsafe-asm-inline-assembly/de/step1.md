# Inline-Assembly

In diesem Schritt führst du kleine Programme mit dem Makro `asm!` aus. Die Assemblersprache und Aufrufkonventionen in den Beispielen gelten für x86-64 unter Linux. Prüfe vor dem Kompilieren mit `rustc -vV`, ob als Host ein x86-64-Linux-System angegeben ist. Andere Ziele können andere Registernamen, Instruktionen oder Aufrufkonventionen verwenden.

Mit Inline-Assembly kannst du Instruktionen in die vom Compiler erzeugte Ausgabe einbetten. Wenn gewöhnlicher Rust-Code denselben Vorgang ausdrücken kann, solltest du ihn bevorzugen. Bei Assembly bist du selbst dafür verantwortlich, alle Eingaben, Ausgaben, Registeränderungen und Speichereffekte korrekt anzugeben.

## Grundlegende Verwendung

Beginnen wir mit dem einfachsten möglichen Beispiel:

```rust
fn main() {
    use std::arch::asm;

    unsafe {
        asm!("nop");
    }
}
```

Damit wird eine NOP-Instruktion (no operation) in die vom Compiler erzeugte Assembly eingefügt. Beachte, dass jeder Aufruf von `asm!` innerhalb eines `unsafe`-Blocks stehen muss, da beliebige Instruktionen eingefügt und dadurch Invarianten verletzt werden können. Die einzufügenden Instruktionen stehen als Zeichenfolgenliteral im ersten Argument des Makros `asm!`.

## Eingaben und Ausgaben

Eine Instruktion einzufügen, die nichts tut, ist wenig spannend. Sehen wir uns stattdessen ein Beispiel an, das Daten verarbeitet:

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

Damit wird der Wert `5` in die Variable vom Typ `u64` mit dem Namen `x` geschrieben. Das Zeichenfolgenliteral mit den Instruktionen ist tatsächlich eine Vorlagenzeichenfolge und folgt denselben Regeln wie ein Rust-Formatstring. Die in die Vorlage eingefügten Argumente sehen jedoch anders aus. Zunächst muss angegeben werden, ob die Variable eine Eingabe oder eine Ausgabe der Inline-Assembly ist. Hier ist sie eine Ausgabe, angegeben mit `out`. Außerdem wird festgelegt, welche Art Register die Assembly für die Variable erwartet. Mit `reg` wird ein beliebiges Allzweckregister ausgewählt. Der Compiler wählt ein geeignetes Register für die Vorlage aus und liest den Wert nach Ende der Inline-Assembly von dort aus.

Hier folgt ein weiteres Beispiel, das auch eine Eingabe verwendet:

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

Damit werden `5` zur Eingabe in der Variable `i` addiert und das Ergebnis in `o` geschrieben. Die Assembly kopiert zunächst den Wert aus `i` in die Ausgabe und addiert dann `5`.

Das Beispiel zeigt mehrere Dinge:

Erstens erlaubt `asm!` mehrere Vorlagenzeichenfolgen als Argumente. Jede wird als eigene Assemblyzeile behandelt, als wären die Zeilen durch Zeilenumbrüche verbunden. Das erleichtert die Formatierung des Assemblycodes.

Zweitens werden Eingaben mit `in` statt `out` deklariert.

Drittens kannst du wie in jedem Formatstring eine Argumentnummer oder einen Namen angeben. Das ist bei Vorlagen für Inline-Assembly besonders nützlich, weil Argumente oft mehrfach verwendet werden. Bei komplexerer Inline-Assembly wird diese Möglichkeit im Allgemeinen empfohlen: Sie verbessert die Lesbarkeit und erlaubt es, Instruktionen umzuordnen, ohne die Argumentreihenfolge zu ändern.

Das obige Beispiel lässt sich weiter verfeinern, sodass die Instruktion `mov` entfällt:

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

`inout` kennzeichnet ein Argument, das zugleich Eingabe und Ausgabe ist. Anders als bei getrennt angegebenen Eingabe- und Ausgabeoperanden wird dabei garantiert, dass beide demselben Register zugewiesen werden.

Für Eingabe und Ausgabe eines `inout`-Operanden können auch unterschiedliche Variablen angegeben werden:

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

## Späte Ausgabeoperanden

Der Rust-Compiler teilt Operanden konservativ zu. Es wird angenommen, dass `out` jederzeit beschrieben werden kann. Daher darf der Operand seinen Speicherort nicht mit einem anderen Argument teilen. Für optimale Leistung ist es jedoch wichtig, möglichst wenige Register zu verwenden, damit diese nicht vor und nach dem Inline-Assembly-Block gespeichert und erneut geladen werden müssen. Dafür bietet Rust den Spezifizierer `lateout`. Er kann für Ausgaben verwendet werden, die erst beschrieben werden, nachdem alle Eingaben gelesen wurden. Außerdem gibt es die Variante `inlateout`.

Das folgende Beispiel kann `inlateout` im Modus `release` und in anderen optimierten Fällen nicht verwenden:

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

Das Beispiel ist sowohl in Debug- als auch in optimierten Builds korrekt, weil es `inout` verwendet. Der Compiler darf für die gleichen Eingabewerte `b` und `c` dasselbe Register verwenden, aber `a` benötigt ein eigenes Register. Die erste Addition ändert `a`, während die zweite noch den ursprünglichen Wert von `c` benötigt. `inlateout` für `a` könnte es dem Compiler erlauben, das Register von `c` wiederzuverwenden und so ein falsches Ergebnis erzeugen.

Das folgende Beispiel kann dagegen `inlateout` verwenden, weil die Ausgabe erst geändert wird, nachdem alle Eingaberegister gelesen wurden:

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

Dieser Assemblyabschnitt funktioniert also auch dann korrekt, wenn `a` und `b` demselben Register zugewiesen werden.

## Explizite Registeroperanden

Einige Instruktionen verwenden implizite Operanden in festgelegten Registern. Um eine Einschränkung zu zeigen, kannst du auch ein Register ausdrücklich auswählen. Hier kehrt `bswap` die Bytes eines 32-Bit-Werts in `eax` um.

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

Bei einem expliziten Registeroperand schreibst du den Registernamen direkt in die Vorlage; ein Platzhalter `{}` ist nicht erforderlich. Positionsoperanden müssen vor benannten und expliziten Operanden stehen. Welche Register verfügbar sind, hängt vom Ziel und den Compilerbeschränkungen ab.

Betrachte dieses Beispiel mit der x86-Instruktion `mul`:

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

Die Instruktion `mul` multipliziert zwei 64-Bit-Eingaben und erzeugt ein 128-Bit-Ergebnis. Der einzige explizite Operand ist ein Register, das mit dem Wert aus `a` belegt wird. Der zweite Operand ist implizit und muss im Register `rax` liegen; dafür wird der Wert aus `b` verwendet. Die niedrigen 64 Ergebnisbits stehen in `rax` und werden in `lo` übernommen. Die hohen 64 Bits stehen in `rdx` und werden in `hi` übernommen. Das Registerpaar rdx:rax enthält das Ergebnis also in der Reihenfolge hoch:niedrig.

## Belegte Register

Inline-Assembly verändert häufig Zustände, die nicht als Ausgabe benötigt werden. Das kann an einem Scratch-Register liegen oder daran, dass eine Instruktion weitere, nicht ausgewertete Zustände ändert. Solche Zustände gelten als „belegt“ (clobbered). Der Compiler muss davon erfahren, damit er sie bei Bedarf vor und nach dem Inline-Assembly-Block sichern und wiederherstellen kann.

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

Im Beispiel liest die Instruktion `cpuid` die CPU-Hersteller-ID. `eax` erhält das maximal unterstützte `cpuid`-Argument; `ebx`, `edx` und `ecx` enthalten anschließend die ASCII-Bytes der Hersteller-ID in genau dieser Reihenfolge.

Auch wenn `eax` später nicht gelesen wird, musst du dem Compiler mitteilen, dass das Register verändert wurde. So kann er vorherige Werte sichern. Dazu wird es als Ausgabe angegeben, aber statt eines Variablennamens steht `_` dort; der Ausgabewert wird dadurch verworfen.

Der Code umgeht außerdem die Einschränkung, dass LLVM `ebx` als reserviertes Register behandelt. LLVM geht davon aus, das Register vollständig zu kontrollieren; deshalb muss es vor Verlassen des Assemblyblocks in seinen ursprünglichen Zustand zurückversetzt werden. Es kann daher nicht als Eingabe oder Ausgabe verwendet werden, außer wenn der Compiler es zur Erfüllung einer allgemeinen Registerklasse verwendet, etwa mit `in(reg)`. Registeroperanden der Klasse `reg` sind bei reservierten Registern riskant: Ohne es zu bemerken, könnten Eingabe und Ausgabe dasselbe Register teilen und sich gegenseitig überschreiben.

Hier dient `rdi` als Zeiger auf das Ausgabearray. Der Code sichert `ebx` mit `push`, liest den Wert aus `ebx` innerhalb des Assemblyblocks in das Array und stellt dann `ebx` mit `pop` wieder her. `push` und `pop` verwenden die vollständige 64-Bit-Version `rbx`, damit das ganze Register gesichert wird. Auf 32-Bit-Zielen würde stattdessen `ebx` für `push` und `pop` verwendet.

Eine allgemeine Registerklasse kann außerdem ein Scratch-Register für die Verwendung innerhalb des Assemblycodes bereitstellen:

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

## Symboloperanden und ABI-Clobbers

Standardmäßig nimmt `asm!` an, dass der Assemblycode den Inhalt jedes Registers beibehält, das nicht als Ausgabe angegeben wurde. Das Argument `clobber_abi` von `asm!` weist den Compiler an, entsprechend der angegebenen ABI (Aufrufkonvention) automatisch alle erforderlichen Clobber-Operanden einzufügen. Register, die von dieser ABI nicht vollständig erhalten bleiben, gelten dabei als belegt. Mehrere `clobber_abi`-Argumente sind möglich; die Clobbers aller angegebenen ABIs werden eingefügt.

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

Unter x86-64 Linux wird das Argument bei diesem Aufruf über `rdi` übergeben und der Rückgabewert über `rax` gelesen. Erwarte `arg = 21` und den Rückgabewert `42`. Andere Plattformen können andere Argumentregister verwenden.

## Registervorlagenmodifizierer

Manchmal musst du genau steuern, wie ein Registername in die Vorlagenzeichenfolge eingesetzt wird. Das ist nötig, wenn die Assemblersprache einer Architektur mehrere Namen für dasselbe Register verwendet. Jeder Name stellt gewöhnlich eine Ansicht auf einen Teil des Registers dar, zum Beispiel auf dessen untere 32 Bits.

Standardmäßig wählt der Compiler immer den Namen für die volle Registergröße, zum Beispiel `rax` auf x86-64 oder `eax` auf x86.

Wie bei Formatstrings lässt sich dieses Verhalten mit Modifizierern an den Operanden in der Vorlagenzeichenfolge überschreiben:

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

Hier beschränkt die Registerklasse `reg_abcd` den Registerzuweiser auf die vier älteren x86-Register `ax`, `bx`, `cx` und `dx`. Bei diesen lassen sich die ersten beiden Bytes unabhängig ansprechen.

Angenommen, der Registerzuweiser weist `x` dem Register `ax` zu. Der Modifizierer `h` gibt den Namen des oberen Bytes dieses Registers aus, `l` den des unteren Bytes. Der Assemblycode wird dadurch zu `mov ah, al` erweitert: Das untere Byte des Werts wird in das obere Byte kopiert.

Wenn du mit einem kleineren Datentyp wie `u16` einen Operanden verwendest und den Vorlagenmodifizierer vergisst, gibt der Compiler eine Warnung aus und schlägt den richtigen Modifizierer vor.

## Speicheradressoperanden

Manche Assemblyinstruktionen erwarten Operanden, die über Speicheradressen oder Speicherstellen übergeben werden. Die von der Zielarchitektur vorgegebene Syntax für Speicheradressen musst du selbst verwenden. Bei x86/x86_64 mit Intel-Syntax umschließt du Eingaben und Ausgaben beispielsweise mit `[]`, um Speicheroperanden zu kennzeichnen:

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

Die Adresse verweist während des gesamten Lesevorgangs auf ein gültiges `u64`. Die Klammern laden den Inhalt dieser Adresse. Da das Beispiel Speicher liest, wäre `nomem` hier falsch.

## Labels

Die Wiederverwendung eines benannten Labels kann zu einem Assembler- oder Linkerfehler oder anderem unerwartetem Verhalten führen. Dazu kann es auf verschiedene Weise kommen:

- ausdrücklich: Ein Label wird innerhalb eines `asm!`-Blocks oder in mehreren Blöcken wiederholt.
- implizit durch Inlining: Der Compiler darf mehrere Kopien eines `asm!`-Blocks erzeugen, etwa wenn die enthaltende Funktion an mehreren Stellen inline eingesetzt wird.
- implizit durch LTO: LTO kann Code aus anderen Crates in dieselbe Codegenerierungseinheit übernehmen und dadurch beliebige Labels einbringen.

Verwende deshalb innerhalb von Inline-Assembly nur **numerische** lokale Labels des GNU-Assemblers. Symbole im Assemblycode zu definieren kann wegen doppelter Symboldefinitionen zu Assembler- oder Linkerfehlern führen.

Bei x86 mit der voreingestellten Intel-Syntax solltest du außerdem Labels vermeiden, die nur aus den Ziffern `0` und `1` bestehen, zum Beispiel `0`, `11` oder `101010`. Wegen möglicher Verwechslung mit binären Literalen könnten sie als Binärwerte interpretiert werden. `options(att_syntax)` beseitigt diese Mehrdeutigkeit, ändert aber die Syntax des gesamten `asm!`-Blocks. Weitere Informationen stehen im letzten Abschnitt zu `options`.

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

Der Wert des Registers `{0}` wird von 10 bis 3 heruntergezählt. Anschließend werden 2 addiert und das Ergebnis in `a` gespeichert.

Das Beispiel zeigt zwei Dinge:

- Dieselbe Zahl kann innerhalb desselben Inline-Blocks mehrfach als Label verwendet werden.
- Wird ein numerisches Label als Referenz verwendet, etwa als Operand einer Instruktion, werden die Suffixe „b“ (zurück) oder „f“ (vorwärts) angehängt. Die Referenz zeigt dann auf das nächstgelegene Label mit dieser Zahl in der angegebenen Richtung.

## Optionen

Standardmäßig wird ein Inline-Assembly-Block wie ein externer FFI-Funktionsaufruf mit benutzerdefinierter Aufrufkonvention behandelt: Er kann Speicher lesen und schreiben, beobachtbare Seiteneffekte haben und Ähnliches. Oft ist es jedoch sinnvoll, dem Compiler genauer mitzuteilen, was der Assemblycode tatsächlich tut, damit er besser optimieren kann.

Sehen wir uns das vorherige Beispiel mit der Instruktion `add` an:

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

Optionen können als optionales letztes Argument an das Makro `asm!` übergeben werden. Hier sind drei Optionen angegeben:

- `pure` bedeutet, dass der Assemblycode keine beobachtbaren Seiteneffekte hat und seine Ausgabe ausschließlich von den Eingaben abhängt. Der Compileroptimierer darf den Inline-Assemblycode dadurch seltener aufrufen oder vollständig entfernen.
- `nomem` bedeutet, dass der Assemblycode keinen Speicher liest oder beschreibt. Standardmäßig nimmt der Compiler an, Inline-Assembly könne auf jede für sie erreichbare Speicheradresse zugreifen, etwa über einen übergebenen Zeiger oder eine globale Variable.
- `nostack` bedeutet, dass der Assemblycode keine Daten auf den Stack legt. Damit kann der Compiler zum Beispiel auf x86-64 die Stack-Red-Zone nutzen und Anpassungen des Stackzeigers vermeiden.

Diese Angaben verbessern die Optimierung von Code mit `asm!`. Beispielsweise können reine `asm!`-Blöcke entfallen, wenn ihre Ausgabe nicht benötigt wird.

Die vollständige Liste der verfügbaren Optionen und ihrer Auswirkungen findest du in der [Referenz](https://doc.rust-lang.org/stable/reference/inline-assembly.html).
