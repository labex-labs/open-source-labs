# Assemblage en ligne

Dans cette étape, vous exécuterez de petits programmes avec la macro `asm!`. L'assemblage et les conventions d'appel ci-dessous sont propres à Linux x86-64. Avant de compiler les exemples, vérifiez que `rustc -vV` indique un hôte x86-64 Linux. D'autres cibles peuvent employer des noms de registres, des instructions ou des conventions d'appel différents.

L'assemblage en ligne permet d'insérer des instructions dans le code d'assemblage produit par le compilateur. Préférez le Rust ordinaire lorsqu'il permet d'exprimer la même opération. Avec l'assemblage, vous devez décrire correctement toutes les entrées, les sorties, les registres modifiés et les effets sur la mémoire.

## Utilisation de base

Commençons par l'exemple le plus simple possible :

```rust
fn main() {
    use std::arch::asm;

    unsafe {
        asm!("nop");
    }
}
```

Cet exemple insère une instruction NOP (aucune opération) dans l'assemblage généré par le compilateur. Notez que chaque appel à `asm!` doit se trouver dans un bloc `unsafe` : il peut insérer des instructions arbitraires et rompre différents invariants. Les instructions à insérer sont données sous forme de littéral chaîne dans le premier argument de la macro `asm!`.

## Entrées et sorties

Insérer une instruction qui ne fait rien est peu utile. Voyons une opération qui agit réellement sur des données :

```rust
fn main() {
    use std::arch::asm;

    let x: u64;
    unsafe {
        asm!("mov {}, 5", out(reg) x);
    }
    assert_eq!(x, 5);
}
```

Ce code écrit la valeur `5` dans la variable `x` de type `u64`. Le littéral chaîne qui décrit les instructions est en fait une chaîne modèle, régie par les mêmes règles que les chaînes de format Rust. Les arguments insérés dans ce modèle ont toutefois une forme différente. Il faut d'abord indiquer si la variable est une entrée ou une sortie de l'assemblage en ligne. Ici, c'est une sortie, déclarée avec `out`. Il faut également préciser la classe de registre attendue. Nous choisissons ici un registre général quelconque avec `reg`. Le compilateur sélectionne un registre approprié, l'insère dans le modèle, puis lit la valeur dans ce registre à la fin de l'assemblage en ligne.

Voici un autre exemple, qui utilise aussi une entrée :

```rust
fn main() {
    use std::arch::asm;

    let i: u64 = 3;
    let o: u64;
    unsafe {
        asm!(
            "mov {0}, {1}",
            "add {0}, 5",
            out(reg) o,
            in(reg) i,
        );
    }
    assert_eq!(o, 8);
}
```

Ce code ajoute `5` à la valeur d'entrée de la variable `i` et écrit le résultat dans `o`. Pour cela, il copie d'abord la valeur de `i` vers la sortie, puis lui ajoute `5`.

Cet exemple illustre plusieurs points :

Premièrement, `asm!` accepte plusieurs arguments de chaîne modèle. Chacun correspond à une ligne d'assemblage distincte, comme si les chaînes étaient réunies en les séparant par des retours à la ligne. Cela facilite la mise en forme du code d'assemblage.

Deuxièmement, les entrées se déclarent avec `in` au lieu de `out`.

Troisièmement, comme dans toute chaîne de format, un argument peut être désigné par son numéro ou par son nom. C'est particulièrement utile dans les modèles d'assemblage en ligne, car les arguments sont souvent réutilisés. Cette notation est généralement recommandée pour les assemblages plus complexes : elle améliore la lisibilité et permet de réordonner les instructions sans modifier l'ordre des arguments.

Nous pouvons affiner l'exemple précédent pour éviter l'instruction `mov` :

```rust
fn main() {
    use std::arch::asm;

    let mut x: u64 = 3;
    unsafe {
        asm!("add {0}, 5", inout(reg) x);
    }
    assert_eq!(x, 8);
}
```

`inout` désigne un argument qui est à la fois une entrée et une sortie. Contrairement à deux opérandes séparées, l'entrée et la sortie sont alors garanties d'utiliser le même registre.

Il est également possible de fournir des variables différentes pour les parties entrée et sortie d'un opérande `inout` :

```rust
fn main() {
    use std::arch::asm;

    let x: u64 = 3;
    let y: u64;
    unsafe {
        asm!("add {0}, 5", inout(reg) x => y);
    }
    assert_eq!(y, 8);
}
```

## Opérandes de sortie tardive

Le compilateur Rust alloue les opérandes avec prudence. Il suppose qu'une sortie `out` peut être écrite à tout moment et ne peut donc pas partager son emplacement avec un autre argument. Pour de bonnes performances, il est toutefois préférable d'utiliser le moins de registres possible afin d'éviter de les sauvegarder puis de les recharger autour du bloc d'assemblage en ligne. Rust fournit le spécificateur `lateout` pour une sortie qui n'est écrite qu'après la consommation de toutes les entrées. Il existe également la variante `inlateout`.

Voici un exemple dans lequel `inlateout` ne peut pas être utilisé en mode `release` ni dans d'autres cas optimisés :

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    let c: u64 = 4;
    unsafe {
        asm!(
            "add {0}, {1}",
            "add {0}, {2}",
            inout(reg) a,
            in(reg) b,
            in(reg) c,
        );
    }
    assert_eq!(a, 12);
}
```

L'exemple précédent est correct en mode debug comme en mode optimisé, car il utilise `inout`. Le compilateur peut partager un registre entre les entrées égales `b` et `c`, mais `a` doit disposer d'un registre distinct. La première addition modifie `a` alors que la seconde a encore besoin de la valeur initiale de `c`. Avec `inlateout` pour `a`, le compilateur pourrait réutiliser le registre de `c` et produire un résultat incorrect.

L'exemple suivant peut en revanche utiliser `inlateout`, car la sortie n'est modifiée qu'après la lecture de tous les registres d'entrée :

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    unsafe {
        asm!("add {0}, {1}", inlateout(reg) a, in(reg) b);
    }
    assert_eq!(a, 8);
}
```

Comme vous pouvez le constater, ce fragment d'assemblage reste correct même si `a` et `b` sont affectés au même registre.

## Opérandes de registre explicites

Certaines instructions utilisent implicitement des registres fixes. Pour illustrer une contrainte, vous pouvez aussi choisir un registre explicite. Ici, `bswap` inverse les octets d'une valeur de 32 bits placée dans `eax`.

```rust
fn main() {
    use std::arch::asm;

    let mut value: u32 = 0x12345678;
    unsafe {
        asm!("bswap eax", inout("eax") value);
    }
    assert_eq!(value, 0x78563412);
}
```

Pour un opérande de registre explicite, écrivez directement le nom du registre dans le modèle : il n'y a pas d'espace réservé `{}`. Les opérandes positionnelles précèdent les opérandes nommées et explicites. Les registres disponibles dépendent de la cible et des contraintes du compilateur.

Considérons cet exemple qui utilise l'instruction x86 `mul` :

```rust
fn main() {
    use std::arch::asm;

    fn mul(a: u64, b: u64) -> u128 {
        let lo: u64;
        let hi: u64;

        unsafe {
            asm!(
                // The x86 mul instruction takes rax as an implicit input and writes
                // the 128-bit result of the multiplication to rdx:rax (high:low).
                "mul {}",
                in(reg) a,
                inlateout("rax") b => lo,
                lateout("rdx") hi
            );
        }

        ((hi as u128) << 64) + lo as u128
    }
    assert_eq!(mul(u64::MAX, 2), u128::from(u64::MAX) * 2);
}
```

L'instruction `mul` multiplie deux valeurs de 64 bits et produit un résultat de 128 bits. L'unique opérande explicite est un registre, alimenté par la variable `a`. Le deuxième opérande est implicite : il doit se trouver dans `rax` et reçoit la valeur de `b`. Les 64 bits de poids faible du résultat se trouvent dans `rax` et sont copiés dans `lo`. Les 64 bits de poids fort se trouvent dans `rdx` et sont copiés dans `hi` ; l'ordre est donc `rdx:rax` (haut:bas).

## Registres modifiés

L'assemblage en ligne modifie souvent un état qui n'est pas nécessaire comme sortie, par exemple lorsqu'une instruction utilise un registre temporaire ou modifie un état que le programme n'examinera pas. Cet état est dit « modifié » (clobbered). Vous devez le signaler au compilateur, qui peut devoir le sauvegarder puis le restaurer autour du bloc d'assemblage en ligne.

```rust
use std::arch::asm;

fn main() {
    // three entries of four bytes each
    let mut name_buf = [0_u8; 12];
    // String is stored as ascii in ebx, edx, ecx in order
    // Because ebx is reserved, the asm needs to preserve the value of it.
    // So we push and pop it around the main asm.
    // 64 bit mode on 64 bit processors does not allow pushing/popping of
    // 32 bit registers (like ebx), so we have to use the extended rbx register instead.

    unsafe {
        asm!(
            "push rbx",
            "cpuid",
            "mov [rdi], ebx",
            "mov [rdi + 4], edx",
            "mov [rdi + 8], ecx",
            "pop rbx",
            // We use a pointer to an array for storing the values to simplify
            // the Rust code at the cost of a couple more asm instructions
            // This is more explicit with how the asm works however, as opposed
            // to explicit register outputs such as `out("ecx") val`
            // The *pointer itself* is only an input even though it's written behind
            in("rdi") name_buf.as_mut_ptr(),
            // select cpuid 0, also specify eax as clobbered
            inout("eax") 0 => _,
            // cpuid clobbers these registers too
            out("ecx") _,
            out("edx") _,
        );
    }

    let name = core::str::from_utf8(&name_buf).unwrap();
    println!("CPU Manufacturer ID: {}", name);
}
```

Dans l'exemple, l'instruction `cpuid` lit l'identifiant du fabricant du processeur. Elle écrit dans `eax` l'argument `cpuid` maximal pris en charge et renvoie l'identifiant sous forme d'octets ASCII dans `ebx`, `edx` puis `ecx`.

Même si la valeur de `eax` n'est jamais lue, il faut signaler au compilateur que ce registre a été modifié afin qu'il puisse sauvegarder sa valeur précédente. Déclarez-le comme une sortie avec `_` à la place d'un nom de variable ; cela indique que la valeur produite est ignorée.

Ce code contourne aussi une restriction de LLVM : `ebx` est un registre réservé que LLVM considère sous son contrôle exclusif et qui doit retrouver sa valeur initiale à la sortie du bloc `asm!`. Il ne peut donc pas servir d'entrée ou de sortie explicite, sauf lorsque le compilateur l'affecte à une classe générale de registres, par exemple `in(reg)`. Les opérandes `reg` sont ainsi risquées avec les registres réservés : une entrée ou une sortie pourrait être corrompue si elle partage ce registre.

Pour contourner cette restriction, le code utilise `rdi` pour pointer vers le tableau de sortie, sauvegarde `ebx` avec `push`, lit `ebx` dans le bloc d'assemblage et copie sa valeur dans le tableau, puis restaure `ebx` avec `pop`. `push` et `pop` utilisent le registre complet `rbx` de 64 bits pour le sauvegarder en entier. Sur une cible 32 bits, les opérations `push`/`pop` utiliseraient plutôt `ebx`.

Une classe générale de registres permet aussi d'obtenir un registre temporaire pour l'assemblage :

```rust
fn main() {
    use std::arch::asm;

    // Multiply x by 6 using shifts and adds
    let mut x: u64 = 4;
    unsafe {
        asm!(
            "mov {tmp}, {x}",
            "shl {tmp}, 1",
            "shl {x}, 2",
            "add {x}, {tmp}",
            x = inout(reg) x,
            tmp = out(reg) _,
        );
    }
    assert_eq!(x, 4 * 6);
}
```

## Opérandes de symbole et registres modifiés par l'ABI

Par défaut, `asm!` suppose que le code d'assemblage préserve le contenu de tout registre qui n'est pas déclaré comme sortie. L'argument `clobber_abi` de `asm!` demande au compilateur d'ajouter automatiquement les opérandes de registres modifiés requises par l'ABI de la convention d'appel indiquée. Tout registre que cette ABI ne préserve pas entièrement est alors considéré comme modifié. Vous pouvez fournir plusieurs arguments `clobber_abi` ; le compilateur ajoutera les modifications prévues par chacun d'eux.

```rust
fn main() {
    use std::arch::asm;

    extern "C" fn foo(arg: i32) -> i32 {
        println!("arg = {}", arg);
        arg.wrapping_mul(2)
    }

    fn call_foo(arg: i32) -> i32 {
        unsafe {
            let result;
            asm!(
                "call {}",
                // Function pointer to call
                in(reg) foo as extern "C" fn(i32) -> i32,
                // 1st argument in rdi
                in("rdi") arg,
                // Return value in rax
                out("rax") result,
                // Mark all registers which are not preserved by the "C" calling
                // convention as clobbered.
                clobber_abi("C"),
            );
            result
        }
    }
    assert_eq!(call_foo(21), 42);
}
```

Sous Linux x86-64, cet appel transmet l'argument dans `rdi` et lit le résultat dans `rax`. Le programme affiche `arg = 21` et renvoie `42`. D'autres plateformes peuvent utiliser d'autres registres pour les arguments.

## Modificateurs du modèle de registre

Il faut parfois contrôler précisément la manière dont le nom d'un registre est inséré dans la chaîne modèle. C'est utile lorsqu'un langage d'assemblage donne plusieurs noms au même registre, chacun désignant une partie de celui-ci, par exemple les 32 bits de poids faible d'un registre de 64 bits.

Par défaut, le compilateur choisit toujours le nom correspondant à la taille entière du registre, comme `rax` sur x86-64 ou `eax` sur x86.

Comme pour les chaînes de format, vous pouvez remplacer ce choix avec des modificateurs appliqués aux opérandes du modèle :

```rust
fn main() {
    use std::arch::asm;

    let mut x: u16 = 0xab;

    unsafe {
        asm!("mov {0:h}, {0:l}", inout(reg_abcd) x);
    }

    assert_eq!(x, 0xabab);
}
```

Ici, la classe `reg_abcd` limite l'allocation aux quatre anciens registres x86 (`ax`, `bx`, `cx` et `dx`), dont les deux premiers octets peuvent être adressés séparément.

Supposons que l'allocateur ait choisi le registre `ax` pour `x`. Le modificateur `h` indique le nom de son octet de poids fort, et `l` celui de son octet de poids faible. Le modèle devient donc `mov ah, al` : il copie l'octet de poids faible vers l'octet de poids fort.

Si vous utilisez un type plus petit, tel que `u16`, et omettez le modificateur de modèle nécessaire, le compilateur émet un avertissement et suggère le modificateur correct.

## Opérandes d'adresse mémoire

Certaines instructions d'assemblage attendent des opérandes transmises par des adresses mémoire ou des emplacements mémoire. Vous devez employer la syntaxe d'adresse définie par l'architecture cible. Par exemple, avec la syntaxe Intel sur x86/x86-64, entourez les opérandes mémoire de crochets `[]` :

```rust
fn main() {
    use std::arch::asm;

    let value: u64 = 37;
    let copy: u64;
    unsafe {
        asm!(
            "mov {result}, [{address}]",
            address = in(reg) &value,
            result = out(reg) copy,
            options(readonly, nostack),
        );
    }
    assert_eq!(copy, 37);
}
```

L'adresse désigne une valeur `u64` qui reste valide pendant toute la lecture. Les crochets chargent son contenu. Comme cet exemple lit la mémoire, l'option `nomem` serait incorrecte.

## Étiquettes

Réutiliser une étiquette nommée, locale ou non, peut provoquer une erreur de l'assembleur ou de l'éditeur de liens, voire d'autres comportements inattendus. Cela peut se produire de plusieurs façons :

- Explicitement : en utilisant une même étiquette plusieurs fois dans un bloc `asm!` ou dans plusieurs blocs.
- Implicitement, à cause de l'inlining : le compilateur peut instancier plusieurs copies d'un bloc `asm!`, par exemple si la fonction qui le contient est intégrée à plusieurs endroits.
- Implicitement, avec LTO : du code d'autres crates peut être placé dans la même unité de génération de code et introduire des étiquettes arbitraires.

Dans l'assemblage en ligne, utilisez donc uniquement des étiquettes locales numériques de l'assembleur GNU. Définir des symboles dans le code d'assemblage peut provoquer des erreurs de l'assembleur ou de l'éditeur de liens à cause de définitions en double.

De plus, en syntaxe Intel par défaut sur x86, évitez les étiquettes composées uniquement des chiffres `0` et `1`, par exemple `0`, `11` ou `101010` : elles pourraient être interprétées comme des valeurs binaires. `options(att_syntax)` supprime cette ambiguïté, mais change la syntaxe de tout le bloc `asm!`. La dernière section explique davantage `options`.

```rust
fn main() {
    use std::arch::asm;

    let a: u64;
    unsafe {
        asm!(
            "mov {0}, 10",
            "2:",
            "sub {0}, 1",
            "cmp {0}, 3",
            "jle 2f",
            "jmp 2b",
            "2:",
            "add {0}, 2",
            out(reg) a
        );
    }
    assert_eq!(a, 5);
}
```

Ce code décrémente la valeur du registre `{0}` de 10 à 3, puis ajoute 2 et stocke le résultat dans `a`.

Cet exemple illustre deux points :

- Une même étiquette numérique peut être définie plusieurs fois dans un même bloc d'assemblage en ligne.
- Lorsqu'une étiquette numérique est utilisée comme référence (par exemple comme opérande d'instruction), ajoutez le suffixe `b` (« vers l'arrière ») ou `f` (« vers l'avant »). La référence désigne alors l'étiquette la plus proche portant ce nombre dans la direction indiquée.

## Options

Par défaut, un bloc d'assemblage en ligne est traité comme un appel de fonction FFI externe avec une convention d'appel personnalisée : il peut lire ou écrire la mémoire, produire des effets de bord observables, etc. Il est souvent préférable de renseigner le compilateur sur les effets réels du code d'assemblage afin qu'il puisse mieux l'optimiser.

Reprenons l'exemple précédent de l'instruction `add` :

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    unsafe {
        asm!(
            "add {0}, {1}",
            inlateout(reg) a, in(reg) b,
            options(pure, nomem, nostack),
        );
    }
    assert_eq!(a, 8);
}
```

Les options sont fournies comme dernier argument facultatif de la macro `asm!`. Cet exemple en utilise trois :

- `pure` signifie que le code d'assemblage n'a aucun effet de bord observable et que sa sortie dépend uniquement de ses entrées. L'optimiseur peut alors appeler l'assemblage en ligne moins souvent, voire le supprimer entièrement.
- `nomem` signifie que le code d'assemblage ne lit ni n'écrit en mémoire. Par défaut, le compilateur suppose que l'assemblage en ligne peut accéder à toute adresse mémoire qui lui est accessible, par exemple par un pointeur passé en opérande ou une variable globale.
- `nostack` signifie que le code d'assemblage n'ajoute aucune donnée à la pile. Le compilateur peut ainsi utiliser des optimisations comme la zone rouge de pile sur x86-64 pour éviter de modifier le pointeur de pile.

Ces informations aident le compilateur à optimiser le code qui utilise `asm!`, par exemple en supprimant les blocs `asm!` purs dont les sorties ne sont pas utilisées.

Consultez la [référence](https://doc.rust-lang.org/stable/reference/inline-assembly.html) pour obtenir la liste complète des options disponibles et leurs effets.
