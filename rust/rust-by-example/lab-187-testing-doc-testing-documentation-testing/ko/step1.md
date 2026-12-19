# 문서 테스트

Rust 프로젝트를 문서화하는 주요 방법은 소스 코드에 주석을 추가하는 것입니다. 설명 문서 주석은 CommonMark Markdown 사양으로 작성되며 코드 블록을 포함할 수 있습니다. Rust 는 정확성을 관리하므로 이러한 코드 블록은 컴파일되어 설명 문서 테스트로 사용됩니다.

````rust
/// First line is a short summary describing function.
///
/// The next lines present detailed documentation. Code blocks start with
/// triple backquotes and have implicit `fn main()` inside
/// and `extern crate <cratename>`. Assume we're testing `doccomments` crate:
///
/// ```
/// let result = doccomments::add(2, 3);
/// assert_eq!(result, 5);
/// ```
pub fn add(a: i32, b: i32) -> i32 {
    a + b
}

/// Usually doc comments may include sections "Examples", "Panics" and "Failures".
///
/// The next function divides two numbers.
///
/// # Examples
///
/// ```
/// let result = doccomments::div(10, 2);
/// assert_eq!(result, 5);
/// ```
///
/// # Panics
///
/// The function panics if the second argument is zero.
///
/// ```should_panic
/// // panics on division by zero
/// doccomments::div(10, 0);
/// ```
pub fn div(a: i32, b: i32) -> i32 {
    if b == 0 {
        panic!("Divide-by-zero error");
    }

    a / b
}
````

설명 문서의 코드 블록은 정기적인 `cargo test` 명령을 실행할 때 자동으로 테스트됩니다.

```shell
$ cargo test
running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

   Doc-tests doccomments

running 3 tests
test src/lib.rs - add (line 7) ... ok
test src/lib.rs - div (line 21) ... ok
test src/lib.rs - div (line 30) ... ok

test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
```

## 설명 문서 테스트의 동기

설명 문서 테스트의 주요 목적은 기능을 연습하는 예제 역할을 하는 것입니다. 이는 중요한 지침 중 하나입니다. 문서에서 예제를 완전한 코드 스니펫으로 사용할 수 있도록 합니다. 하지만 `?`를 사용하면 `main`이 `unit`을 반환하기 때문에 컴파일이 실패합니다. 설명 문서에서 일부 소스 줄을 숨길 수 있는 기능이 도움이 됩니다. `fn try_main() -> Result<(), ErrorType>`을 작성하고 숨기고 숨겨진 `main`에서 `unwrap`할 수 있습니다. 복잡해 보이나요? 예제를 보겠습니다.

````rust
/// Using hidden `try_main` in doc tests.
///
/// ```
/// # // hidden lines start with `#` symbol, but they're still compilable!
/// # fn try_main() -> Result<(), String> { // line that wraps the body shown in doc
/// let res = doccomments::try_div(10, 2)?;
/// # Ok(()) // returning from try_main
/// # }
/// # fn main() { // starting main that'll unwrap()
/// #    try_main().unwrap(); // calling try_main and unwrapping
/// #                         // so that test will panic in case of error
/// # }
/// ```
pub fn try_div(a: i32, b: i32) -> Result<i32, String> {
    if b == 0 {
        Err(String::from("Divide-by-zero"))
    } else {
        Ok(a / b)
    }
}
````
