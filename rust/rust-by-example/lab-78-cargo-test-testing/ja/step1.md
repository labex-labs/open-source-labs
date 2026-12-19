# テスト

私たちが知っているように、テストはソフトウェアのどの部分にも不可欠です！Rust は、ユニットテストと統合テストに対して一流のサポートを備えています（TRPL の[この章](https://doc.rust-lang.org/book/ch11-00-testing.html)を参照）。

上記のリンクされたテストの章から、ユニットテストと統合テストを書く方法がわかります。組織的には、ユニットテストをそれがテストするモジュールに配置し、統合テストを独自の`tests/`ディレクトリに配置することができます。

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

`tests`内の各ファイルは、独立した[統合テスト](https://doc.rust-lang.org/book/ch11-03-test-organization.html#integration-tests)です。つまり、依存クレートから呼び出されているかのように、ライブラリをテストするためのテストです。

テストの章では、3 つの異なるテストスタイル：ユニット、ドキュメント、および統合について詳しく説明されています。

`cargo`は自然に、すべてのテストを実行する簡単な方法を提供します！

```shell
cargo test
```

以下のような出力が表示されるはずです。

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

また、名前がパターンに一致するテストを実行することもできます。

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

注意点として 1 つだけ：Cargo は複数のテストを同時に実行する場合があるので、互いに競合しないようにしてください。

この並列実行が問題を引き起こす 1 つの例は、2 つのテストがファイルに出力する場合です。例えば、以下のようになります。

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

意図したのは以下のようになるはずです。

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

2つのファイルテストを実行した後、共有ファイルを確認します。これは考えられる出力順の一例です。実際の順序は実行によって変わることがあります。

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
