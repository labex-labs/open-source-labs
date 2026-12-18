# 内联汇编

本步骤将通过小程序练习 `asm!` 宏。下文的汇编指令和调用约定适用于 x86-64 Linux。编译示例前，请确认 `rustc -vV` 报告的主机目标是 x86-64 Linux。其他目标平台可能使用不同的寄存器名称、指令或调用约定。

内联汇编可以将指令嵌入编译器生成的代码中。如果普通 Rust 能表达相同操作，应优先使用普通 Rust。使用汇编时，你必须准确描述所有输入、输出、寄存器改动和内存影响。

## 基本用法

先看最简单的示例：

```rust
fn main() {
    use std::arch::asm;

    unsafe {
        asm!("nop");
    }
}
```

这会在编译器生成的汇编代码中插入一条 NOP（无操作）指令。请注意，所有 `asm!` 调用都必须放在 `unsafe` 块中，因为它们可以插入任意指令并破坏各种不变量。要插入的指令以字符串字面量形式列在 `asm!` 宏的第一个参数中。

## 输入和输出

只插入一条不执行任何操作的指令比较乏味。下面让指令实际处理数据：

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

这会将数值 `5` 写入 `u64` 变量 `x`。用于指定指令的字符串字面量实际上是模板字符串，其规则与 Rust 格式字符串相同。不过，插入模板的参数形式可能与你熟悉的格式字符串参数不同。首先要指定变量是内联汇编的输入还是输出；这里它是输出，因此用 `out` 声明。还要指定汇编使用哪类寄存器存放变量；这里用 `reg` 表示任意通用寄存器。编译器会选取合适的寄存器填入模板，并在内联汇编执行完后从该寄存器读取变量。

下面再看一个同时使用输入的示例：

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

这会将变量 `i` 中的输入值加上 `5`，并把结果写入变量 `o`。具体而言，汇编先把 `i` 的值复制到输出位置，再加上 `5`。

这个示例展示了几点：

首先，`asm!` 可以接收多个模板字符串参数；每个参数都作为单独一行汇编代码处理，效果如同用换行符将它们连接起来。这使汇编代码更容易排版。

其次，输入使用 `in` 而不是 `out` 声明。

第三，和其他格式字符串一样，可以通过编号或名称指定参数。内联汇编模板中的参数经常会重复使用，因此这种方式尤其有用。对于较复杂的内联汇编，通常建议采用这种方式，因为它能提升可读性，也便于在不调整参数顺序的情况下重新排列指令。

还可以进一步改进上面的示例，省去 `mov` 指令：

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

`inout` 用于声明一个同时作为输入和输出的操作数。它与分别指定输入和输出的区别在于，`inout` 保证两者分配到同一个寄存器。

也可以为 `inout` 操作数的输入部分和输出部分指定不同的变量：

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

## 延迟输出操作数

Rust 编译器会较为保守地分配操作数。它假设 `out` 可能随时被写入，因此不能与其他参数共用位置。但为了获得良好性能，尽量减少寄存器使用很重要，这样就无需在内联汇编块前后保存和重新加载寄存器。Rust 提供了 `lateout` 说明符，用于那些只会在所有输入都已读取后才写入的输出；还提供了 `inlateout` 变体。下面的 `asm!` 会根据这些约束分配寄存器。

下面的示例说明，在 `release` 模式或其他优化情形下不能使用 `inlateout`：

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

该示例使用 `inout`，因此在调试和优化构建中都正确。编译器可能会让相等的输入 `b` 和 `c` 共用一个寄存器，但 `a` 需要使用不同的寄存器。第一次加法会改变 `a`，而第二次加法仍需要原始的 `c`。如果这里将 `a` 声明为 `inlateout`，编译器可能让它与 `c` 共用寄存器，从而产生错误结果。

不过，下面的示例可以使用 `inlateout`，因为输出只会在所有输入寄存器都读取之后才被修改：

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

如你所见，即使 `a` 和 `b` 被分配到同一寄存器，这段汇编仍能正确运行。

## 显式寄存器操作数

有些指令要求操作数使用固定寄存器。也可以在说明约束时显式选择寄存器。这里，`bswap` 会反转存放在 `eax` 中的 32 位数值的字节顺序。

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

对于显式寄存器操作数，应在模板中直接写寄存器名称，不使用 `{}` 占位符。位置操作数应放在命名操作数和显式寄存器操作数之前。可用寄存器取决于目标平台和编译器的约束。

再看一个使用 x86 `mul` 指令的示例：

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

这个示例用 `mul` 将两个 64 位输入相乘，得到 128 位结果。显式操作数只有一个寄存器，它由变量 `a` 提供。另一个操作数是隐式的，必须放在 `rax` 中，由变量 `b` 提供。结果的低 64 位存放在 `rax`，再赋给变量 `lo`；高 64 位存放在 `rdx`，再赋给变量 `hi`。因此寄存器顺序是 `rdx:rax`，即高位在前、低位在后。

## 被破坏的寄存器

很多时候，内联汇编会修改并非输出所需的状态。这通常是因为汇编需要使用临时寄存器，或指令会修改后续不需要检查的状态。这类状态通常称为“被破坏”。必须告知编译器，因为编译器可能需要在内联汇编块前后保存和恢复这些状态。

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

上例使用 `cpuid` 指令读取 CPU 制造商 ID。该指令将支持的最大 `cpuid` 参数写入 `eax`，并按 ASCII 字节顺序将 CPU 制造商 ID 写入 `ebx`、`edx` 和 `ecx`。

即使后续不会读取 `eax`，仍要告知编译器该寄存器已被修改，以便编译器保存汇编执行前这些寄存器中的值。做法是将寄存器声明为输出，并用 `_` 代替变量名，表示丢弃输出值。

这段代码也绕过了 LLVM 将 `ebx` 作为保留寄存器的限制。LLVM 假定自己完全控制该寄存器，因此在离开汇编块前必须恢复其原值；所以该寄存器不能用作输入或输出，**除非**编译器用它满足通用寄存器类（例如 `in(reg)`）。使用保留寄存器时，`reg` 操作数可能很危险，因为输入或输出可能意外与其共用寄存器，导致值被破坏。

为避免这个问题，代码使用 `rdi` 保存输出数组的指针，通过 `push` 保存 `ebx`，在汇编块中把 `ebx` 的内容写入数组，再用 `pop` 恢复 `ebx`。`push` 和 `pop` 使用寄存器完整的 64 位版本 `rbx`，以确保整个寄存器都被保存。对于 32 位目标，代码会在 `push`/`pop` 中使用 `ebx`。

也可以使用通用寄存器类，在汇编代码中取得一个临时寄存器：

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

## 符号操作数和 ABI 破坏

默认情况下，`asm!` 假设汇编代码会保留所有未声明为输出的寄存器内容。`asm!` 的 `clobber_abi` 参数会根据指定的调用约定 ABI 自动插入必要的破坏操作数：该 ABI 中未完全保留的寄存器都会被视为已破坏。可以指定多个 `clobber_abi` 参数，编译器会插入所有指定 ABI 对应的破坏操作数。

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

在 x86-64 Linux 上，调用通过 `rdi` 传递参数，并通过 `rax` 读取返回值。预期会输出 `arg = 21`，并返回 `42`。其他平台可能使用不同的参数寄存器。

## 寄存器模板修饰符

有时需要精细控制插入模板字符串的寄存器名称格式。当某种架构的汇编语言对同一寄存器有多个名称时，就会用到这项功能；这些名称通常代表寄存器的不同子部分，例如 64 位寄存器的低 32 位。

默认情况下，编译器始终选择表示完整寄存器宽度的名称，例如 x86-64 上的 `rax`、x86 上的 `eax` 等。

与格式字符串类似，可以给模板字符串操作数添加修饰符来覆盖默认行为：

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

这个示例使用 `reg_abcd` 寄存器类，将寄存器分配限制在 4 个传统 x86 寄存器（`ax`、`bx`、`cx`、`dx`）之内；这些寄存器的低两个字节可以分别寻址。

假设寄存器分配器将 `x` 放在 `ax` 中。`h` 修饰符会生成该寄存器高字节的名称，`l` 修饰符会生成低字节的名称。因此，汇编展开为 `mov ah, al`，把数值的低字节复制到高字节。

如果操作数使用较小的数据类型（例如 `u16`）却没有使用模板修饰符，编译器会发出警告并建议正确的修饰符。

## 内存地址操作数

有时汇编指令需要通过内存地址或内存位置传递操作数。你必须手动使用目标架构规定的内存地址语法。例如，在 x86/x86_64 上使用 Intel 汇编语法时，应将输入或输出放在 `[]` 中，以表示它是内存操作数：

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

该地址在整个读取期间都指向有效的 `u64`（英文说明如此表述；不过示例中的参数实际声明为 `u16`，即 16 位控制字）。方括号表示读取该地址处的内容。这个示例会读取内存，因此不能使用 `nomem`。

## 标签

重复使用命名标签（无论是否为局部标签）都可能导致汇编器或链接器报错，也可能引发其他异常行为。标签重复可能由多种情况造成，包括：

- 显式重复：在一个 `asm!` 块中多次使用同一标签，或在多个块中重复使用。
- 内联导致的隐式重复：编译器可以实例化 `asm!` 块的多个副本，例如包含该块的函数被内联到多个位置时。
- LTO 导致的隐式重复：LTO 可能会将其他 crate 的代码放入同一代码生成单元，因此可能引入任意标签。

因此，内联汇编中应只使用 GNU 汇编器的**数字局部标签**。在汇编代码中定义符号可能因为符号重复而导致汇编器或链接器报错。

此外，在 x86 默认 Intel 语法下，由于可能与二进制字面量混淆，不应使用完全由数字 `0` 和 `1` 组成的标签，例如 `0`、`11` 或 `101010`，因为它们可能被解释为二进制值。使用 `options(att_syntax)` 可以避免歧义，但会改变整个 `asm!` 块的语法。关于 `options` 的更多信息，请参阅下面的“选项”一节。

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

这会将 `{0}` 寄存器中的值从 10 递减到 3，然后加 2 并存入 `a`。

这个示例说明了几点：

- 首先，在同一个内联块中可以多次使用同一个数字作为标签。
- 其次，将数字标签作为引用（例如用作指令操作数）时，应在数字后加 `b`（“向后”）或 `f`（“向前”）后缀。这样会引用沿该方向最近的同号标签。

## 选项

默认情况下，内联汇编块的处理方式与使用自定义调用约定的外部 FFI 函数调用相同：它可以读写内存、产生可观察副作用等。不过，很多情况下，向编译器提供更多关于汇编实际行为的信息，可以帮助编译器更好地优化代码。

以之前的 `add` 指令示例为例：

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

选项可以作为 `asm!` 宏的可选末尾参数。这里指定了三个选项：

- `pure` 表示汇编没有可观察副作用，且输出只取决于输入。编译器优化器因此可以减少调用内联汇编的次数，甚至完全移除它。
- `nomem` 表示汇编不读写内存。默认情况下，编译器会假设内联汇编可以读写任何它能访问的内存地址，例如通过操作数传入的指针或全局变量访问的地址。
- `nostack` 表示汇编不会向栈中压入任何数据。这使编译器能够使用 x86-64 栈红区等优化，避免调整栈指针。

这些选项能帮助编译器更好地优化使用 `asm!` 的代码，例如移除输出不再需要的纯汇编块。

所有可用选项及其作用，请参阅[参考文档](https://doc.rust-lang.org/stable/reference/inline-assembly.html)。
