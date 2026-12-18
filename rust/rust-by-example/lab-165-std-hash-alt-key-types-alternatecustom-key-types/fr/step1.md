# Types de clés alternatifs ou personnalisés

Dans cette étape, vous allez utiliser deux champs pour identifier un livre dans le catalogue d'une bibliothèque. Une clé d'une `HashMap` standard doit implémenter à la fois `Eq` et `Hash`.

- Un `bool` n'a que deux valeurs possibles.
- Les types entiers comme `i32` et `u64` implémentent ces deux traits.
- Une `HashMap` dont les clés sont des `String` peut recevoir une référence empruntée `&str` lors d'un appel à `.get()`.

Les types à virgule flottante `f32` et `f64` n'implémentent ni l'un ni l'autre de ces traits. Par exemple, une valeur NaN n'est pas égale à elle-même. Un `Vec<T>` implémente les deux traits lorsque `T` les implémente, mais il faut vérifier séparément chaque type de collection.

Enregistrez cet exemple sous `main.rs`. L'attribut `#[derive(PartialEq, Eq, Hash)]` génère pour `BookKey` des implémentations d'égalité et de hachage utilisant ses deux champs. Deux clés égales doivent avoir le même hash.

```rust
use std::collections::HashMap;

#[derive(PartialEq, Eq, Hash)]
struct BookKey {
    series: String,
    volume: u32,
}

fn main() {
    let mut catalog = HashMap::new();
    let key = BookKey {
        series: String::from("Rust"),
        volume: 1,
    };
    catalog.insert(key, "Shelf A");

    for volume in [1, 2] {
        let query = BookKey {
            series: String::from("Rust"),
            volume,
        };
        match catalog.get(&query) {
            Some(shelf) => println!("Volume {}: {}", volume, shelf),
            None => println!("Volume {}: not found", volume),
        }
    }
}
```

Compilez et exécutez le fichier.

```bash
rustc main.rs && ./main
```

Sortie attendue :

```text
Volume 1: Shelf A
Volume 2: not found
```

La première recherche utilise une nouvelle valeur dont les champs correspondent à ceux de la clé enregistrée. La deuxième ne change que `volume` ; `.get()` renvoie donc `None`.
