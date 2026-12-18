# En tant que paramètres d'entrée

Dans cette étape, vous allez associer trois closures aux fonctions qui les appellent. Un paramètre générique `F` peut représenter de nombreux types de closures différents. La contrainte de trait indique comment la fonction peut appeler la closure.

- `Fn` autorise les appels par référence partagée. La première closure possède une chaîne et se contente de la lire ; l'appelant peut donc l'invoquer plusieurs fois.
- `FnMut` autorise les appels par référence mutable. La deuxième closure incrémente un compteur capturé. L'appelant doit pouvoir modifier la closure.
- `FnOnce` autorise un appel qui consomme la closure. La troisième closure déplace la chaîne qu'elle a capturée en la transmettant à `drop`.

Toutes les closures implémentent `FnOnce`. Une closure qui implémente `Fn` implémente aussi `FnMut`. Choisissez une contrainte qui autorise les appels nécessaires. Si une fonction n'appelle son argument qu'une seule fois, `FnOnce` accepte le plus grand éventail de closures.

Enregistrez le programme suivant dans `main.rs`.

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

Compilez et exécutez le fichier.

```bash
rustc main.rs && ./main
```

Sortie attendue :

```text
Input: 3
Result: 6
Input: 3
Again: 6
Count: 2
Goodbye
```

Notez que `move` transfère la propriété de `label` à `double` au moment de la création de la closure. Chaque appel emprunte ensuite cette chaîne pour l'afficher ; la closure implémente donc toujours `Fn`. La dernière closure consomme `farewell` lors de son appel et ne peut donc pas être rappelée.
