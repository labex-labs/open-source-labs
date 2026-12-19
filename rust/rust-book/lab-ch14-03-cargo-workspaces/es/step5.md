# Agregando una Prueba a un Espacio de Trabajo

Para otra mejora, agreguemos una prueba de la función `add_one::add_one` dentro del crate `add_one`:

Nombre del archivo: `add_one/src/lib.rs`

```rust
pub fn add_one(x: i32) -> i32 {
    x + 1
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn it_works() {
        assert_eq!(3, add_one(2));
    }
}
```

Ahora ejecute `cargo test` en el directorio `add` de nivel superior. Ejecutar `cargo test` en un espacio de trabajo estructurado como este ejecutará las pruebas para todos los crates en el espacio de trabajo:

```bash
$ cargo test
   Compiling add_one v0.1.0 (file:///projects/add/add_one)
   Compiling adder v0.1.0 (file:///projects/add/adder)
    Finished test [unoptimized + debuginfo] target(s) in 0.27s
     Running unittests src/lib.rs (target/debug/deps/add_one-f0253159197f7841)

running 1 test
test tests::it_works ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out;
finished in 0.00s

     Running unittests src/main.rs (target/debug/deps/adder-49979ff40686fa8e)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out;
finished in 0.00s

   Doc-tests add_one

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out;
finished in 0.00s
```

La primera sección de la salida muestra que la prueba `it_works` en el crate `add_one` pasó. La siguiente sección muestra que se encontraron cero pruebas en el crate `adder`, y luego la última sección muestra que se encontraron cero pruebas de documentación en el crate `add_one`.

También podemos ejecutar las pruebas para un crate en particular en un espacio de trabajo desde el directorio de nivel superior usando la bandera `-p` y especificando el nombre del crate que queremos probar:

```bash
$ cargo test -p add_one
    Finished test [unoptimized + debuginfo] target(s) in 0.00s
     Running unittests src/lib.rs (target/debug/deps/add_one-b3235fea9a156f74)

running 1 test
test tests::it_works ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out;
finished in 0.00s

   Doc-tests add_one

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out;
finished in 0.00s
```

Esta salida muestra que `cargo test` solo ejecutó las pruebas para el crate `add_one` y no ejecutó las pruebas del crate `adder`.

Si publica los crates en el espacio de trabajo en *https://crates.io*, cada crate en el espacio de trabajo debe ser publicado por separado. Al igual que `cargo test`, podemos publicar un crate en particular en nuestro espacio de trabajo usando la bandera `-p` y especificando el nombre del crate que queremos publicar.

Para más práctica, agregue un crate `add_two` a este espacio de trabajo de manera similar al crate `add_one`!

A medida que su proyecto crece, considere usar un espacio de trabajo: proporciona componentes individuales más fáciles de entender y más pequeños que un gran bloque de código. Además, mantener los crates en un espacio de trabajo puede facilitar la coordinación entre los crates si a menudo se modifican al mismo tiempo.
