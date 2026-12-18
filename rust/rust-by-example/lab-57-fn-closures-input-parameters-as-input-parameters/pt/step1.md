# Parâmetros de entrada

Nesta etapa, você associará três closures às funções que os chamam. Um parâmetro genérico `F` pode representar vários tipos concretos de closure. O limite de trait de `F` especifica como a função pode chamá-lo.

- `Fn` permite chamadas por uma referência compartilhada. O primeiro closure possui uma string e apenas a lê; por isso, o chamador pode invocá-lo repetidamente.
- `FnMut` permite chamadas por uma referência mutável. O segundo closure incrementa um contador capturado, então o chamador precisa de acesso mutável ao closure.
- `FnOnce` permite uma chamada que consome o closure. O terceiro closure move a string capturada para fora ao passá-la a `drop`.

Todos os closures implementam `FnOnce`. Um closure que implementa `Fn` também implementa `FnMut`, e um closure que implementa `FnMut` também implementa `FnOnce`. Escolha um limite que permita as chamadas necessárias. Se uma função chamar seu argumento apenas uma vez, `FnOnce` aceita a maior variedade de closures.

Salve o programa a seguir como `main.rs`.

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

Compile e execute o arquivo.

```bash
rustc main.rs && ./main
```

Saída esperada:

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

Observe que `move` transfere a propriedade de `label` para `double` quando o closure é criado. Cada chamada empresta essa string para imprimi-la, então o closure ainda implementa `Fn`. O último closure consome `farewell` durante a chamada, portanto não pode ser chamado novamente.
