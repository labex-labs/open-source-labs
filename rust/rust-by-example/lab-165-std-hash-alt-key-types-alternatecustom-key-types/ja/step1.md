# 代替／カスタムキー型

このステップでは、図書目録で本を識別するために2つのフィールドを使います。標準の `HashMap` のキーは `Eq` と `Hash` の両方を実装する必要があります。

- `bool` が取り得る値は2種類だけです。
- `i32` や `u64` などの整数型は、どちらのトレイトも実装しています。
- キーが `String` のマップでは、`.get()` の呼び出しに借用した `&str` を渡せます。

浮動小数点型の `f32` と `f64` は、どちらのトレイトも実装していません。たとえば、NaN値は自分自身と等しくなりません。`Vec<T>` は `T` が両方のトレイトを実装している場合に、その両方を実装します。ただし、コレクション型ごとに個別に確認してください。

この例を `main.rs` として保存します。属性 `#[derive(PartialEq, Eq, Hash)]` は、`BookKey` の両方のフィールドを使って等価性とハッシュの実装を生成します。等しいキーは同じハッシュ値になる必要があります。

```rust
use std::collections::HashMap;

#[derive(PartialEq, Eq, Hash)]
struct BookKey {
    series: String,
    volume: u32,
}

fn main() {
    let mut catalog = HashMap::new();
    let key = BookKey {
        series: String::from("Rust"),
        volume: 1,
    };
    catalog.insert(key, "Shelf A");

    for volume in [1, 2] {
        let query = BookKey {
            series: String::from("Rust"),
            volume,
        };
        match catalog.get(&query) {
            Some(shelf) => println!("Volume {}: {}", volume, shelf),
            None => println!("Volume {}: not found", volume),
        }
    }
}
```

ファイルをコンパイルして実行します。

```bash
rustc main.rs && ./main
```

期待される出力：

```text
Volume 1: Shelf A
Volume 2: not found
```

最初の検索では、保存済みのキーと同じフィールド値を持つ新しい値を使います。2回目の検索では `volume` だけが異なるため、`.get()` は `None` を返します。検索を成功させるには、`series` と `volume` の両方が一致する必要があります。
