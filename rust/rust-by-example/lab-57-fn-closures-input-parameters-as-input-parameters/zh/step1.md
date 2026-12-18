# 作为输入参数

本步骤将让你把三个闭包分别匹配到调用它们的函数。泛型参数 `F` 可以表示许多不同的闭包类型；trait 约束则说明函数能够以何种方式调用闭包。

- `Fn` 允许通过共享引用调用闭包。第一个闭包拥有一个字符串，但只读取它，因此调用方可以反复调用该闭包。
- `FnMut` 允许通过可变引用调用闭包。第二个闭包会递增捕获的计数器，因此调用方需要对闭包进行可变访问。
- `FnOnce` 允许以消耗闭包的方式调用它。第三个闭包通过将捕获的字符串传给 `drop`，把它移出闭包。

所有闭包都实现了 `FnOnce`。实现 `Fn` 的闭包也会实现 `FnMut`。应根据所需的调用方式选择合适的约束。如果函数只调用参数一次，`FnOnce` 能接受范围最广的闭包。

将下面的程序保存为 `main.rs`。

```rust
fn apply_to_3<F: Fn(i32) -> i32>(f: &F) -> i32 {
    f(3)
}

fn call_twice<F: FnMut()>(mut f: F) {
    f();
    f();
}

fn call_once<F: FnOnce()>(f: F) {
    f();
}

fn main() {
    let label = String::from("Input");
    let double = move |x| {
        println!("{}: {}", label, x);
        2 * x
    };
    println!("Result: {}", apply_to_3(&double));
    println!("Again: {}", apply_to_3(&double));

    let mut count = 0;
    call_twice(|| count += 1);
    println!("Count: {}", count);

    let farewell = String::from("Goodbye");
    call_once(|| {
        println!("{}", farewell);
        drop(farewell);
    });
}
```

编译并运行该文件。

```bash
rustc main.rs && ./main
```

预期输出：

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

注意，创建 `double` 时，`move` 会将 `label` 的所有权转移给闭包。每次调用时，闭包都会借用该字符串来打印，因此它仍然实现 `Fn`。最后一个闭包会在调用时消耗 `farewell`，所以不能再次调用。
