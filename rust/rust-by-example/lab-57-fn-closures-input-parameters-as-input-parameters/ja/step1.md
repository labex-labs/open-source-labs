# 入力パラメータとして

このステップでは、3つのクロージャを、それらを呼び出す関数に対応させます。ジェネリック型パラメータ `F` はさまざまな具体的なクロージャ型を表します。そのトレイト境界によって、関数がクロージャをどのように呼び出せるかが決まります。

- `Fn` は共有参照を通じて呼び出せます。最初のクロージャは文字列を所有して読み取るだけなので、呼び出し側は繰り返し呼び出せます。
- `FnMut` は可変参照を通じて呼び出せます。2番目のクロージャはキャプチャしたカウンターを増やすため、呼び出し側にはクロージャへの可変アクセスが必要です。
- `FnOnce` はクロージャを消費する呼び出しを許可します。3番目のクロージャは、キャプチャした文字列を `drop` に渡して外へムーブします。

すべてのクロージャは `FnOnce` を実装します。`Fn` を実装するクロージャは `FnMut` も実装します。必要な呼び出しを許可する境界を選んでください。引数のクロージャを1回だけ呼び出す関数なら、`FnOnce` は最も広い種類のクロージャを受け入れます。

次のプログラムを `main.rs` として保存します。

```rust
fn apply_to_3<F: Fn(i32) -> i32>(f: &F) -> i32 {
    f(3)
}

fn call_twice<F: FnMut()>(mut f: F) {
    f();
    f();
}

fn call_once<F: FnOnce()>(f: F) {
    f();
}

fn main() {
    let label = String::from("Input");
    let double = move |x| {
        println!("{}: {}", label, x);
        2 * x
    };
    println!("Result: {}", apply_to_3(&double));
    println!("Again: {}", apply_to_3(&double));

    let mut count = 0;
    call_twice(|| count += 1);
    println!("Count: {}", count);

    let farewell = String::from("Goodbye");
    call_once(|| {
        println!("{}", farewell);
        drop(farewell);
    });
}
```

ファイルをコンパイルして実行します。

```bash
rustc main.rs && ./main
```

期待される出力:

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

クロージャの作成時に `move` を使うと、`label` の所有権が `double` に移ります。呼び出しのたびに、その文字列を表示するために借用します。そのため、このクロージャは引き続き `Fn` を実装します。最後のクロージャは呼び出し時に `farewell` を消費するので、再度呼び出すことはできません。
