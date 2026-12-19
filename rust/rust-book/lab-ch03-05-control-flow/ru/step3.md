# Обработка нескольких условий с else if

Вы можете использовать несколько условий, комбинируя `if` и `else` в `else if`-выражении. Например:

Имя файла: `src/main.rs`

```rust
fn main() {
    let number = 6;

    if number % 4 == 0 {
        println!("number is divisible by 4");
    } else if number % 3 == 0 {
        println!("number is divisible by 3");
    } else if number % 2 == 0 {
        println!("number is divisible by 2");
    } else {
        println!("number is not divisible by 4, 3, or 2");
    }
}
```

Эта программа имеет четыре возможных пути выполнения. После запуска ее вы должны увидеть следующий вывод:

```bash
$ cargo run
   Compiling branches v0.1.0 (file:///projects/branches)
    Finished dev [unoptimized + debuginfo] target(s) in 0.31s
     Running `target/debug/branches`
number is divisible by 3
```

При выполнении программа по очереди проверяет условия выражений `if` и выполняет тело первого из них, для которого условие равно `true`. Хотя 6 делится на 2, в выводе нет строки «number is divisible by 2». Нет и текста «number is not divisible by 4, 3, or 2» из блока `else`. Rust выполняет только блок первого истинного условия (`true`). Как только оно найдено, остальные условия даже не проверяются.

Слишком много выражений `else if` затрудняют чтение кода. Если у вас несколько таких выражений, подумайте о рефакторинге. В главе 6 мы рассмотрим мощную конструкцию ветвления Rust, подходящую для подобных случаев, — `match`.
