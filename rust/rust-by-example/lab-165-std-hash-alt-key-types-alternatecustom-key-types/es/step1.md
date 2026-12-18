# Tipos de claves alternativos/personalizados

En este paso usarás dos campos para identificar un libro en el catálogo de una biblioteca. Una clave de un `HashMap` estándar debe implementar tanto `Eq` como `Hash`.

- Un `bool` solo puede tener dos valores posibles.
- Los tipos enteros, como `i32` y `u64`, implementan ambos traits.
- Un mapa con claves `String` admite un `&str` prestado al llamar a `.get()`.

Los tipos de punto flotante `f32` y `f64` no implementan ninguno de los dos traits. Por ejemplo, un valor NaN no es igual a sí mismo. `Vec<T>` implementa ambos traits cuando los implementa `T`, pero debes comprobar cada tipo de colección por separado.

Guarda este ejemplo como `main.rs`. El atributo `#[derive(PartialEq, Eq, Hash)]` genera implementaciones de igualdad y hash que usan ambos campos de `BookKey`. Las claves iguales deben tener el mismo hash.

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

Compila y ejecuta el archivo.

```bash
rustc main.rs && ./main
```

Salida esperada:

```text
Volume 1: Shelf A
Volume 2: not found
```

La primera consulta usa un valor nuevo con los mismos campos que la clave almacenada. La segunda solo cambia `volume`, por lo que `.get()` devuelve `None`.
