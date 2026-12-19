# Testes

Como sabemos, os testes são essenciais para qualquer software! Rust possui suporte de primeira classe para testes unitários e de integração ([consulte este capítulo](https://doc.rust-lang.org/book/ch11-00-testing.html) no TRPL).

A partir dos capítulos de testes vinculados acima, vemos como escrever testes unitários e testes de integração. Organizacionalmente, podemos colocar testes unitários nos módulos que testam e testes de integração em seu próprio diretório `tests/`:

```txt
foo
├── Cargo.toml
├── src
│   └── main.rs
│   └── lib.rs
└── tests
    ├── my_test.rs
    └── my_other_test.rs
```

Cada arquivo em `tests` é um teste de integração separado ([veja aqui](https://doc.rust-lang.org/book/ch11-03-test-organization.html#integration-tests)), ou seja, um teste que visa testar sua biblioteca como se estivesse sendo chamada de um crate dependente.

O capítulo de Testes detalha os três estilos de teste diferentes: Unitário, Documentação e Integração.

O `cargo` fornece naturalmente uma maneira fácil de executar todos os seus testes!

```shell
cargo test
```

Você deve ver uma saída como esta:

```shell
$ cargo test
   Compiling blah v0.1.0 (file:///nobackup/blah)
    Finished dev [unoptimized + debuginfo] target(s) in 0.89 secs
     Running target/debug/deps/blah-d3b32b97275ec472

running 4 tests
test test_bar ... ok
test test_baz ... ok
test test_foo_bar ... ok
test test_foo ... ok

test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
```

Você também pode executar testes cujos nomes correspondem a um padrão:

```shell
cargo test test_foo
```

```shell
$ cargo test test_foo
   Compiling blah v0.1.0 (file:///nobackup/blah)
    Finished dev [unoptimized + debuginfo] target(s) in 0.35 secs
     Running target/debug/deps/blah-d3b32b97275ec472

running 2 tests
test test_foo ... ok
test test_foo_bar ... ok

test result: ok. 2 passed; 0 failed; 0 ignored; 0 measured; 2 filtered out
```

Um aviso importante: o Cargo pode executar vários testes simultaneamente, portanto, certifique-se de que eles não entrem em conflito uns com os outros.

Um exemplo de como essa concorrência pode causar problemas é se dois testes escreverem em um arquivo, como abaixo:

```rust
#[cfg(test)]
mod tests {
    // Import the necessary modules
    use std::fs::OpenOptions;
    use std::io::Write;

    // This test writes to a file
    #[test]
    fn test_file() {
        // Opens the file ferris.txt or creates one if it doesn't exist.
        let mut file = OpenOptions::new()
            .append(true)
            .create(true)
            .open("ferris.txt")
            .expect("Failed to open ferris.txt");

        // Print "Ferris" 5 times.
        for _ in 0..5 {
            file.write_all("Ferris\n".as_bytes())
                .expect("Could not write to ferris.txt");
        }
    }

    // This test tries to write to the same file
    #[test]
    fn test_file_also() {
        // Opens the file ferris.txt or creates one if it doesn't exist.
        let mut file = OpenOptions::new()
            .append(true)
            .create(true)
            .open("ferris.txt")
            .expect("Failed to open ferris.txt");

        // Print "Corro" 5 times.
        for _ in 0..5 {
            file.write_all("Corro\n".as_bytes())
                .expect("Could not write to ferris.txt");
        }
    }
}
```

Embora a intenção seja obter o seguinte:

```shell
$ cat ferris.txt
Ferris
Ferris
Ferris
Ferris
Ferris
Corro
Corro
Corro
Corro
Corro
```

Depois de executar os dois testes que escrevem no arquivo, confira o conteúdo de `ferris.txt`. A saída abaixo mostra uma das ordens possíveis. A ordem das linhas pode variar a cada execução.

```shell
$ cat ferris.txt
Corro
Ferris
Corro
Ferris
Corro
Ferris
Corro
Ferris
Corro
Ferris
```
