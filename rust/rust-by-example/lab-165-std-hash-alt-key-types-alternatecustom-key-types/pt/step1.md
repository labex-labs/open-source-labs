# Tipos de chave alternativos/personalizados

Nesta etapa, você usará dois campos para identificar um livro em um catálogo de biblioteca. Uma chave em um `HashMap` padrão precisa implementar tanto `Eq` quanto `Hash`.

- `bool` tem apenas dois valores possíveis.
- Tipos inteiros como `i32` e `u64` implementam ambas as traits.
- Um mapa com chaves `String` pode receber um `&str` emprestado em uma chamada a `.get()`.

Os tipos de ponto flutuante `f32` e `f64` não implementam nenhuma das duas traits. Por exemplo, um valor NaN não é igual a si mesmo. `Vec<T>` implementa ambas as traits quando `T` também as implementa, mas cada tipo de coleção deve ser verificado separadamente.

Salve este exemplo como `main.rs`. O atributo `#[derive(PartialEq, Eq, Hash)]` gera implementações de igualdade e hash que usam os dois campos de `BookKey`. Chaves iguais precisam produzir o mesmo hash.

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


Compile e execute o arquivo.

```bash
rustc main.rs && ./main
```


Saída esperada:

```text
Volume 1: Shelf A
Volume 2: not found
```


A primeira consulta usa um novo valor com os mesmos campos da chave armazenada. A segunda altera somente `volume`, por isso `.get()` retorna `None`.
