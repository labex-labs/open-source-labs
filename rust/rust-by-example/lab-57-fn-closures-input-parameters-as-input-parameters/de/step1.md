# Als Eingabeparameter

In diesem Schritt ordnen Sie drei Closures den Funktionen zu, die sie aufrufen. Ein generischer Parameter `F` kann für viele verschiedene Closure-Typen stehen. Seine Trait-Bedingung legt fest, wie die Funktion die Closure aufrufen darf.

- `Fn` erlaubt Aufrufe über eine gemeinsame Referenz. Die erste Closure besitzt einen String und liest ihn nur, daher kann der Aufrufer sie wiederholt aufrufen.
- `FnMut` erlaubt Aufrufe über eine veränderliche Referenz. Die zweite Closure erhöht einen erfassten Zähler. Der Aufrufer benötigt daher veränderlichen Zugriff auf die Closure.
- `FnOnce` erlaubt einen Aufruf, bei dem die Closure verbraucht wird. Die dritte Closure verschiebt ihren erfassten String nach außen, indem sie ihn an `drop` übergibt.

Alle Closures implementieren `FnOnce`. Eine Closure, die `Fn` implementiert, implementiert auch `FnMut`. Wählen Sie die Trait-Bedingung passend zu den benötigten Aufrufen. Wenn eine Funktion ihr Argument nur einmal aufruft, akzeptiert `FnOnce` die größte Auswahl an Closures.

Speichern Sie das folgende Programm als `main.rs`.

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

Kompilieren und starten Sie die Datei.

```bash
rustc main.rs && ./main
```

Erwartete Ausgabe:

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

Beachten Sie: `move` überträgt den Besitz von `label` beim Erstellen der Closure `double` in diese Closure. Bei jedem Aufruf wird der String zum Ausgeben nur ausgeliehen. Die Closure implementiert weiterhin `Fn`. Die letzte Closure verbraucht `farewell` während ihres Aufrufs und kann daher nicht erneut aufgerufen werden.