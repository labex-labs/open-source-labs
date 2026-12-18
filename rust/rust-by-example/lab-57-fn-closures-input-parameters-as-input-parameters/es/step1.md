# Como parámetros de entrada

En este paso, relacionarás tres cierres con las funciones que los invocan. Un parámetro genérico `F` puede representar muchos tipos concretos de cierre. El límite de trait indica cómo puede invocarlo la función.

- `Fn` permite invocar el cierre mediante una referencia compartida. El primer cierre posee una cadena y solo la lee, por lo que quien lo llama puede invocarlo varias veces.

- `FnMut` permite invocarlo mediante una referencia mutable. El segundo cierre incrementa un contador capturado, así que quien lo llama necesita acceso mutable al cierre.

- `FnOnce` permite una llamada que consume el cierre. El tercer cierre mueve fuera su cadena capturada al pasársela a `drop`.

Todos los cierres implementan `FnOnce`. Un cierre que implementa `Fn` también implementa `FnMut` (y, por tanto, `FnOnce`). Elige un límite que permita las llamadas que necesitas. Si una función invoca su argumento una sola vez, `FnOnce` acepta el conjunto más amplio de cierres.

Guarda el siguiente programa como `main.rs`.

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

Compila y ejecuta el archivo.

```bash
rustc main.rs && ./main
```

La salida esperada es:

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

Observa que `move` transfiere la propiedad de `label` a `double` al crear el cierre. Cada llamada toma prestada esa cadena para imprimirla, por lo que el cierre sigue implementando `Fn`. El último cierre consume `farewell` durante la llamada y, por eso, no se puede volver a invocar.
