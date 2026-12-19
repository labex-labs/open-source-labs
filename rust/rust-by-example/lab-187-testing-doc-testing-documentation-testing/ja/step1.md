# ドキュメントテスト

Rust プロジェクトを文書化する主な方法は、ソースコードに注釈を付けることです。ドキュメントコメントは CommonMark Markdown 仕様で書かれ、コードブロックをサポートしています。Rust は正確性を保証するので、これらのコードブロックはコンパイルされ、ドキュメントテストとして使用されます。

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

ドキュメント内のコードブロックは、通常の `cargo test` コマンドを実行すると自動的にテストされます:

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

## ドキュメントテストの目的

ドキュメントテストの主な目的は、機能をテストするための例として機能することです。これは、最も重要なガイドラインの 1 つです。これにより、ドキュメントからの例を完全なコードスニペットとして使用できます。ただし、`?` を使用するとコンパイルが失敗します。なぜなら `main` は `unit` を返すからです。ドキュメントから一部のソース行を非表示にする機能が役に立ちます。`fn try_main() -> Result<(), ErrorType>` を書き、非表示にして、非表示の `main` で `unwrap` します。難しそうですか？ 以下に例があります:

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
