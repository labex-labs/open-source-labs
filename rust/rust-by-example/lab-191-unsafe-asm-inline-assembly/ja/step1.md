# インラインアセンブリ

このステップでは `asm!` マクロを使った短いプログラムを実行します。以下のアセンブリと呼び出し規約は x86-64 Linux 向けです。コンパイル前に `rustc -vV` の結果でホストが x86-64 Linux であることを確認してください。ほかのターゲットではレジスタ名、命令、呼び出し規約が異なる場合があります。

インラインアセンブリを使うと、コンパイラーが生成するコードに命令を埋め込めます。同じ処理を通常の Rust で表せる場合は、そちらを優先してください。アセンブリを使う場合、すべての入力、出力、レジスタの変更、メモリーへの作用を正確に記述する責任があります。

## 基本的な使い方

まず、最も簡単な例を見てみましょう。

```rust
fn main() {
    use std::arch::asm;

    unsafe {
        asm!("nop");
    }
}
```

このコードは、コンパイラーが生成するアセンブリに NOP（何もしない）命令を挿入します。任意の命令を挿入して不変条件を破る可能性があるため、すべての `asm!` 呼び出しは `unsafe` ブロック内に置く必要があります。挿入する命令は `asm!` マクロの最初の引数に文字列リテラルとして指定します。

## 入力と出力

何もしない命令だけでは物足りません。データを実際に扱う例を見てみましょう。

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

このコードは値 `5` を `u64` 変数 `x` に書き込みます。命令を指定する文字列リテラルはテンプレート文字列であり、Rust のフォーマット文字列と同じ規則に従います。ただし、テンプレートに渡す引数には別の指定が必要です。まず、変数がインラインアセンブリへの入力か出力かを指定します。この例では出力なので `out` を使います。次に、変数をどの種類のレジスタに割り当てるかを指定します。ここでは任意の汎用レジスタを表す `reg` を使い、コンパイラーが適切なレジスタを選びます。アセンブリの実行後、コンパイラーはそのレジスタから値を読み取ります。

入力も使う例を見てみましょう。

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

この例は入力変数 `i` に `5` を加え、結果を `o` に書き込みます。具体的には `i` の値を出力先へコピーしてから `5` を加えています。

この例からいくつかの点が分かります。

まず、`asm!` にはテンプレート文字列を複数渡せます。それぞれがアセンブリの1行として扱われ、行間に改行を入れて結合した場合と同じになります。命令を読みやすく整形できます。

次に、入力は `out` ではなく `in` で宣言します。

さらに、通常のフォーマット文字列と同様、引数番号や名前で参照できます。引数を複数回使う場合に便利です。複雑なインラインアセンブリでは、読みやすさを高め、引数順を変えずに命令を並べ替えられるため、この方法が推奨されます。

次の例では `mov` 命令を使わずに同じ処理を書きます。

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

`inout` は入力と出力の両方を表します。入力と出力を別々に指定する方法と異なり、両方に同じレジスタを割り当てることが保証されます。

`inout` オペランドの入力側と出力側に、別の変数を指定することもできます。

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

## 遅延出力オペランド

Rust コンパイラーは、オペランドのレジスタ割り当てを保守的に行います。`out` はいつでも書き込まれる可能性があると仮定されるため、ほかの引数とレジスタを共有できません。一方、最適な性能を得るには使用レジスタを減らし、インラインアセンブリの前後で保存・再読み込みする必要を抑えることが重要です。このため Rust には `lateout` 指定子があります。すべての入力を読み取った後にだけ書き込まれる出力に使えます。`inlateout` もあります。

次は、`release` モードなどの最適化時に `inlateout` を使えない例です。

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

この例は `inout` を使うので、debug ビルドと最適化ビルドの両方で正しく動きます。入力 `b` と `c` は同じ値なので、コンパイラーは両方に同じレジスタを割り当てることがあります。しかし `a` には別のレジスタが必要です。最初の加算で `a` を変更した後も、2回目の加算では元の `c` を使うからです。ここで `a` に `inlateout` を使うと、`c` のレジスタを再利用できてしまい、誤った結果になる可能性があります。

一方、次の例ではすべての入力レジスタを読み取った後に出力を変更するため、`inlateout` を使えます。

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

このアセンブリでは `a` と `b` に同じレジスタが割り当てられても正しく動作します。

## 明示的なレジスタオペランド

一部の命令は固定レジスタを暗黙のオペランドとして使います。制約を示すためにレジスタを明示して選ぶこともできます。ここでは `bswap` が `eax` にある32ビット値のバイト順を反転します。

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

明示的なレジスタオペランドでは、テンプレートにレジスタ名を直接書きます。`{}` のプレースホルダーは使いません。位置指定オペランドは、名前付きオペランドや明示的オペランドより前に置きます。使用可能なレジスタはターゲットとコンパイラーの制約によって異なります。

x86 の `mul` 命令を使う次の例を見てみましょう。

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

この例では `mul` で2つの64ビット入力を乗算し、128ビットの結果を得ます。明示的なオペランドは1つで、変数 `a` の値が入ります。もう一方は暗黙のオペランドで、`rax` レジスタを使い、変数 `b` の値を入れます。結果の下位64ビットは `rax` に格納され、変数 `lo` に読み取られます。上位64ビットは `rdx` に格納され、変数 `hi` に読み取られます。レジスタの組み合わせは `rdx:rax`（上位:下位）の順です。

## clobber されるレジスタ

インラインアセンブリは、出力として必要でない状態を変更することがあります。これはスクラッチレジスタを使う場合や、後で調べる必要のない状態を命令が変更する場合などです。この状態を一般に clobber と呼びます。アセンブリの前後でコンパイラーが状態を保存・復元する必要があるため、変更をコンパイラーに伝えます。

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

この例では `cpuid` 命令で CPU メーカー ID を読み取ります。この命令は、サポートされる最大の `cpuid` 引数を `eax` に書き込み、メーカー ID の ASCII バイトを `ebx`、`edx`、`ecx` の順に書き込みます。

`eax` を後で読み取らなくても、レジスタが変更されたことをコンパイラーに伝える必要があります。そうすればコンパイラーは、asm の前にレジスタにあった値を保存できます。変数名の代わりに `_` を指定した出力オペランドとして宣言すると、その値を破棄することを表せます。

このコードは、LLVM で `ebx` が予約レジスタである制約にも対処します。LLVM はこのレジスタを完全に制御できると仮定し、asm ブロックを抜ける前に元の値へ戻す必要があります。そのため、コンパイラーが `in(reg)` などの汎用レジスタクラスを割り当てる場合を除いて、入力や出力には使えません。予約レジスタを使う際に `reg` オペランドを使うと、同じレジスタが割り当てられて入力や出力を意図せず壊す可能性があります。

ここでは `rdi` に出力配列へのポインターを入れ、`push` で `ebx` を保存します。asm ブロック内で `ebx` の値を配列へ書き込み、`pop` で `ebx` を元の状態に戻します。レジスタ全体を保存するため、`push` と `pop` には64ビット版の `rbx` を使います。32ビットターゲットでは `ebx` を使います。

汎用レジスタクラスを使い、asm コード内で使うスクラッチレジスタを確保することもできます。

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

## シンボルオペランドと ABI clobber

デフォルトでは、出力として指定していないレジスタの内容はアセンブリコードが保持すると `asm!` は仮定します。`asm!` の `clobber_abi` 引数を使うと、呼び出し規約 ABI に応じて必要な clobber オペランドをコンパイラーが自動で挿入します。その ABI で完全に保持されないレジスタは clobber として扱われます。複数の `clobber_abi` 引数を指定すると、指定したすべての ABI に必要な clobber が挿入されます。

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

x86-64 Linux では、引数は `rdi` 経由で渡され、戻り値は `rax` 経由で読み取られます。`arg = 21` と戻り値 `42` が出力されます。ほかのプラットフォームでは引数レジスタが異なる場合があります。

## レジスタテンプレート修飾子

レジスタ名をテンプレート文字列に挿入するとき、書式を細かく指定したい場合があります。アーキテクチャによっては同じレジスタに複数の名前があり、それぞれがレジスタの一部を表すためです（たとえば、64ビットレジスタの下位32ビット）。

デフォルトでは、コンパイラーはレジスタ全体のサイズを表す名前を選びます（x86-64 では `rax`、x86 では `eax` など）。

フォーマット文字列と同じように、テンプレート文字列オペランドに修飾子を指定してこの動作を変更できます。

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

この例では `reg_abcd` レジスタクラスを使い、昔からある4つの x86 レジスタ `ax`、`bx`、`cx`、`dx` に割り当てを制限します。各レジスタの最初の2バイトは別々にアクセスできます。

レジスタ割り当てで `x` に `ax` が選ばれたとします。`h` 修飾子は上位バイトのレジスタ名を、`l` 修飾子は下位バイトのレジスタ名を出力します。そのため asm コードは `mov ah, al` に展開され、値の下位バイトを上位バイトへコピーします。

オペランドに小さいデータ型（たとえば `u16`）を使い、テンプレート修飾子を指定し忘れると、コンパイラーは警告を出し、正しい修飾子を提案します。

## メモリアドレスオペランド

アセンブリ命令がメモリアドレスを介したオペランドを必要とする場合があります。ターゲットアーキテクチャで定義されたメモリアドレス構文を使います。たとえば x86/x86_64 の Intel 構文では、メモリーオペランドを示すため入力や出力を `[]` で囲みます。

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

このアドレスは読み取り中ずっと有効な `u64` を指します。角括弧によって、その内容を読み込みます。この例はメモリーを読むため、`nomem` は誤りです。

## ラベル

ローカルかどうかにかかわらず、名前付きラベルを再利用すると、アセンブラーやリンカーのエラー、または予期しない動作につながることがあります。再利用は次のような場合に起きます。

- 明示的な再利用：1つの `asm!` ブロック内、または複数ブロックで同じラベルを使う。
- インライン化による暗黙の再利用：関数が複数箇所にインライン化され、コンパイラーが `asm!` ブロックを複製する。
- LTO による暗黙の再利用：ほかのクレートのコードが同じコード生成単位に配置され、任意のラベルが持ち込まれる。

そのため、インラインアセンブリでは GNU アセンブラーの**数値ローカルラベル**だけを使ってください。アセンブリでシンボルを定義すると、重複したシンボル定義が原因でアセンブラーやリンカーのエラーになることがあります。

また x86 の既定 Intel 構文では、2進リテラルとの曖昧さがあるため、`0`、`11`、`101010` など `0` と `1` だけで構成されるラベルは避けてください。2進数として解釈される可能性があります。`options(att_syntax)` を使えば曖昧さを回避できますが、`asm!` ブロック全体の構文に影響します。詳細は最後の「オプション」を参照してください。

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

このコードは `{0}` レジスタの値を10から3まで減らし、さらに2を加えて `a` に格納します。

この例では、次の点を示しています。

- 同じ数値を1つのインラインブロック内の複数のラベルとして使えます。
- 数値ラベルを参照（命令オペランドなど）するときは、接尾辞 `b`（後方）または `f`（前方）を付けます。この接尾辞は、同じ数字で定義された、指定方向で最も近いラベルを指します。

## オプション

デフォルトでは、インラインアセンブリブロックは独自の呼び出し規約を持つ外部 FFI 関数呼び出しのように扱われます。メモリーを読み書きしたり、観測可能な副作用を持ったりする可能性があります。アセンブリの動作をコンパイラーに詳しく伝えると、よりよく最適化できる場合があります。

前の `add` 命令の例を使います。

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

オプションは `asm!` マクロの最後に任意で指定します。この例では3つのオプションを指定しています。

- `pure` は、asm に観測可能な副作用がなく、出力が入力だけに依存することを示します。コンパイラーはインライン asm の実行回数を減らしたり、完全に削除したりできます。
- `nomem` は、asm がメモリーを読み書きしないことを示します。指定しない場合、コンパイラーは、オペランドで渡したポインターやグローバル変数など、アクセス可能な任意のメモリーを読み書きすると仮定します。
- `nostack` は、asm がスタックにデータを push しないことを示します。x86-64 のスタックレッドゾーンなどの最適化を使い、スタックポインターの調整を避けられます。

これらの指定によって、`asm!` を含むコードをコンパイラーがよりよく最適化できます。たとえば、必要な出力のない pure な `asm!` ブロックは削除されることがあります。

利用可能なオプションとその効果の一覧は、[リファレンス](https://doc.rust-lang.org/stable/reference/inline-assembly.html)を参照してください。
