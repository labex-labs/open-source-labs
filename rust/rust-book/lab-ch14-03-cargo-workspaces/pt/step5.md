# Adicionando um Teste a um Workspace

Para outra melhoria, vamos adicionar um teste da função `add_one::add_one` dentro do crate `add_one`:

Nome do arquivo: `add_one/src/lib.rs`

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

Agora execute `cargo test` no diretório `add` de nível superior. Executar `cargo test` em um workspace estruturado como este executará os testes para todos os crates no workspace:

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

A primeira seção da saída mostra que o teste `it_works` no crate `add_one` passou. A próxima seção mostra que zero testes foram encontrados no crate `adder`, e então a última seção mostra que zero testes de documentação foram encontrados no crate `add_one`.

Também podemos executar testes para um crate específico em um workspace a partir do diretório de nível superior usando a flag `-p` e especificando o nome do crate que queremos testar:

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

Esta saída mostra que `cargo test` executou apenas os testes para o crate `add_one` e não executou os testes do crate `adder`.

Se você publicar os crates no workspace em *https://crates.io*, cada crate no workspace precisará ser publicado separadamente. Como `cargo test`, podemos publicar um crate específico em nosso workspace usando a flag `-p` e especificando o nome do crate que queremos publicar.

Para prática adicional, adicione um crate `add_two` a este workspace de maneira semelhante ao crate `add_one`!

À medida que seu projeto cresce, considere usar um workspace: ele fornece componentes individuais menores e mais fáceis de entender do que um grande bloco de código. Além disso, manter os crates em um workspace pode facilitar a coordenação entre os crates se eles forem frequentemente alterados ao mesmo tempo.
