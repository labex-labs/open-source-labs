# Alternative und benutzerdefinierte Schlüsseltypen

In diesem Schritt verwendest du zwei Felder, um ein Buch in einem Bibliothekskatalog zu identifizieren. Ein Schlüssel in einer standardmäßigen `HashMap` muss sowohl `Eq` als auch `Hash` implementieren.

- Ein `bool` hat nur zwei mögliche Werte.
- Integer-Typen wie `i32` und `u64` unterstützen beide Traits.
- Eine Map mit `String`-Schlüsseln kann bei einem Aufruf von `&str` in `.get()` einen geliehenen Wert entgegennehmen.

Die Fließkommatypen `f32` und `f64` implementieren keinen der beiden Traits. Ein NaN-Wert ist beispielsweise nicht gleich sich selbst. `Vec<T>` implementiert beide Traits, sofern `T` sie implementiert. Prüfe jedoch jeden Sammlungstyp einzeln.

Speichere dieses Beispiel als `main.rs`. Das Attribut `#[derive(PartialEq, Eq, Hash)]` erzeugt Gleichheits- und Hash-Implementierungen, die beide Felder von `BookKey` verwenden. Gleiche Schlüssel müssen denselben Hashwert haben.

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

Kompiliere die Datei und führe sie aus.

```bash
rustc main.rs && ./main
```

Erwartete Ausgabe:

```text
Volume 1: Shelf A
Volume 2: not found
```

Die erste Abfrage verwendet einen neuen Wert mit denselben Feldern wie der gespeicherte Schlüssel. Bei der zweiten Abfrage wird nur `volume` geändert, daher gibt `.get()` den Wert `None` zurück.
