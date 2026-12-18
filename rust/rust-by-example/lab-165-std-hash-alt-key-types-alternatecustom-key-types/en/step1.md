# Alternate/custom key types

In this step, you will use two fields to identify a book in a library catalog. A key in a standard `HashMap` needs to implement both `Eq` and `Hash`.

- A `bool` has only two possible values.
- Integer types such as `i32` and `u64` support both traits.
- A map with `String` keys can accept a borrowed `&str` in a call to `.get()`.

The floating-point types `f32` and `f64` implement neither trait. For example, a NaN value does not compare equal to itself. A `Vec<T>` implements both traits when `T` does, but you should check each collection type separately.

Save this example as `main.rs`. The attribute `#[derive(PartialEq, Eq, Hash)]` generates equality and hashing implementations that use both fields of `BookKey`. Equal keys must have the same hash.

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

Compile and run the file.

```bash
rustc main.rs && ./main
```

Expected output:

```text
Volume 1: Shelf A
Volume 2: not found
```

The first query uses a new value with the same fields as the stored key. The second changes only `volume`, so `.get()` returns `None`.
