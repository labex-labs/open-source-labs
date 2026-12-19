# 테스트

소프트웨어의 어떤 부분에도 테스트는 필수적입니다! Rust 는 단위 테스트와 통합 테스트에 대한 우수한 지원을 제공합니다 ([TRPL 의 이 장](https://doc.rust-lang.org/book/ch11-00-testing.html) 참조).

위 링크된 테스트 챕터에서 단위 테스트와 통합 테스트를 작성하는 방법을 볼 수 있습니다. 조직적으로, 단위 테스트는 테스트하는 모듈 내에, 통합 테스트는 자체 `tests/` 디렉토리에 배치할 수 있습니다.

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

`tests` 디렉토리의 각 파일은 별도의 [통합 테스트](https://doc.rust-lang.org/book/ch11-03-test-organization.html#integration-tests)입니다. 즉, 종속된 크레이트에서 호출되는 것처럼 라이브러리를 테스트하기 위한 테스트입니다.

테스트 챕터에서는 단위, 문서, 통합의 세 가지 테스트 스타일을 자세히 설명합니다.

`cargo`는 자연스럽게 모든 테스트를 실행하는 쉬운 방법을 제공합니다!

```shell
cargo test
```

다음과 같은 출력을 볼 수 있습니다.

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

패턴과 일치하는 테스트를 실행할 수도 있습니다.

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

주의 사항: Cargo 는 여러 테스트를 동시에 실행할 수 있으므로 서로 경쟁하지 않도록 해야 합니다.

이러한 동시 실행으로 문제가 발생하는 한 가지 예는 두 개의 테스트가 아래와 같이 파일로 출력하는 경우입니다.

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

의도는 다음과 같습니다.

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

다음은 가능한 순서 중 하나입니다. 실제 순서는 실행할 때마다 달라질 수 있습니다.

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
