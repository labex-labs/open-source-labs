# As input parameters

In this step, you will match three closures to the functions that call them. A generic parameter `F` can stand for many different closure types. Its trait bound says how the function can call it.

- `Fn` allows calls through a shared reference. The first closure owns a string and only reads it, so the caller can invoke it repeatedly.
- `FnMut` allows calls through a mutable reference. The second closure increments a captured counter. The caller needs mutable access to the closure.
- `FnOnce` permits a call that consumes the closure. The third closure moves its captured string out by passing it to `drop`.

All closures implement `FnOnce`. A closure implementing `Fn` also implements `FnMut`. Choose a bound that allows the calls you need. For a function that calls its argument only once, `FnOnce` accepts the widest range of closures.

Save the following program as `main.rs`.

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

Compile and run the file.

```bash
rustc main.rs && ./main
```

Expected output:

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

Notice that `move` transfers ownership of `label` into `double` when the closure is created. Each call borrows that string for printing. The closure still implements `Fn`. The last closure consumes `farewell` during its call, so it cannot be called again.
