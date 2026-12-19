# Dokumentationstests

Die primäre Methode der Dokumentation eines Rust-Projekts ist die Annotation des Quellcodes. Dokumentationskommentare werden in der CommonMark Markdown-Spezifikation geschrieben und unterstützen darin Codeblöcke. Rust kümmert sich um die Korrektheit, sodass diese Codeblöcke kompiliert und als Dokumentationstests verwendet werden.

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

Codeblöcke in der Dokumentation werden automatisch getestet, wenn der reguläre Befehl `cargo test` ausgeführt wird:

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

## Motivation hinter den Dokumentationstests

Der Hauptzweck von Dokumentationstests ist, als Beispiele zu dienen, die die Funktionalität testen, was eine der wichtigsten Richtlinien ist. Es ermöglicht, Beispiele aus der Dokumentation als vollständige Codeausschnitte zu verwenden. Aber das Verwenden von `?` führt zum Kompilierungsfehler, da `main` `unit` zurückgibt. Die Möglichkeit, einige Quellzeilen von der Dokumentation zu verstecken, kommt uns entgegen: Man kann `fn try_main() -> Result<(), ErrorType>` schreiben, es verstecken und es in verstecktem `main` `unwrap`en. Klingt kompliziert? Hier ist ein Beispiel:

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
