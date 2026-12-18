# Альтернативные и пользовательские типы ключей

На этом шаге вы будете использовать два поля, чтобы идентифицировать книгу в библиотечном каталоге. Ключ стандартного `HashMap` должен реализовывать оба трейта: `Eq` и `Hash`.

- У `bool` всего два возможных значения.
- Целочисленные типы, например `i32` и `u64`, реализуют оба трейта.
- Если в `HashMap` используются ключи типа `String`, при вызове `.get()` можно передать заимствованный `&str`.

Типы с плавающей точкой `f32` и `f64` не реализуют ни один из этих трейтов. Например, значение NaN не равно самому себе. Тип `Vec<T>` реализует оба трейта, если их реализует `T`, однако для каждого типа коллекции это нужно проверять отдельно.

Сохраните этот пример в файле `main.rs`. Атрибут `#[derive(PartialEq, Eq, Hash)]` создаёт реализации сравнения и хеширования, учитывающие оба поля `BookKey`. Равные ключи должны иметь одинаковый хеш.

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

Скомпилируйте и запустите файл.

```bash
rustc main.rs && ./main
```

Ожидаемый вывод:

```text
Volume 1: Shelf A
Volume 2: not found
```

В первом запросе используется новое значение с теми же полями, что и у сохранённого ключа. Во втором меняется только `volume`, поэтому `.get()` возвращает `None`.
