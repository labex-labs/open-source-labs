# Тестирование

Как мы знаем, тестирование является неотъемлемой частью любого программного обеспечения! Rust имеет первоклассную поддержку для модульных и интеграционных тестов (см. [этот раздел](https://doc.rust-lang.org/book/ch11-00-testing.html) в TRPL).

Из разделов о тестировании, ссыланных выше, мы узнаем, как писать модульные и интеграционные тесты. Организационно мы можем размещать модульные тесты в модулях, которые они тестируют, а интеграционные тесты в собственной директории `tests/`:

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

Каждый файл в `tests` является отдельным [интеграционным тестом](https://doc.rust-lang.org/book/ch11-03-test-organization.html#integration-tests), то есть тестом, предназначенным для тестирования вашей библиотеки, как будто она вызывается из зависимой коробки.

Раздел о Тестировании подробно описывает три различных стиля тестирования: модульные, документационные и интеграционные.

`cargo` естественно предоставляет простой способ запустить все ваши тесты!

```shell
cargo test
```

Вы должны увидеть вывод в таком виде:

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

Вы также можете запустить тесты, чье имя соответствует шаблону:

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

Одна важная вещь: Cargo может запускать несколько тестов одновременно, поэтому убедитесь, что они не конфликтуют друг с другом.

Одним примером, когда параллелизм вызывает проблемы, является ситуация, когда два теста выводят данные в файл, как ниже:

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

Хотя ожидаемый результат следующий:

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

После запуска обоих тестов изучите общий файл. Ниже показан один возможный порядок строк; фактический порядок может отличаться:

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
