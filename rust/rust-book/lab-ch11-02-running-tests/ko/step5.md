# 개별 테스트 실행

`cargo test`에 테스트 함수의 이름을 전달하여 해당 테스트만 실행할 수 있습니다.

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

`one_hundred`라는 이름의 테스트만 실행되었고, 다른 두 테스트는 해당 이름과 일치하지 않았습니다. 테스트 출력은 마지막에 `2 filtered out`을 표시하여 실행되지 않은 테스트가 더 있음을 알려줍니다.

이러한 방식으로 여러 테스트의 이름을 지정할 수 없습니다. `cargo test`에 제공된 첫 번째 값만 사용됩니다. 하지만 여러 테스트를 실행하는 방법이 있습니다.
