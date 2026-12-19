# Executando Testes Individuais

Podemos passar o nome de qualquer função de teste para `cargo test` para executar apenas esse teste:

```bash
$ cargo test one_hundred
   Compiling adder v0.1.0 (file:///projects/adder)
    Finished test [unoptimized + debuginfo] target(s) in 0.69s
     Running unittests src/lib.rs (target/debug/deps/adder-
92948b65e88960b4)

running 1 test
test tests::one_hundred ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 2
filtered out; finished in 0.00s
```

Apenas o teste com o nome `one_hundred` foi executado; os outros dois testes não corresponderam a esse nome. A saída do teste nos informa que tínhamos mais testes que não foram executados, exibindo `2 filtered out` no final.

Não podemos especificar os nomes de vários testes dessa forma; apenas o primeiro valor fornecido para `cargo test` será usado. Mas existe uma maneira de executar vários testes.
