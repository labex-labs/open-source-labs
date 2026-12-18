# Analyse de nombres

Dans cette étape, vous allez analyser des nombres avec le package standard Go `strconv`. Ouvrez `~/project/number-parsing.go`. Le fichier de départ contient un marqueur `TODO` dans `main` ; remplacez le fichier par l’exemple complet ci-dessous.

- Utilisez `ParseFloat` pour une valeur à virgule flottante. L’entrée utilise un point décimal, même si votre langue emploie habituellement une virgule.
- Utilisez `ParseInt` pour les entiers signés. Une base de `0` laisse le préfixe déterminer la base ; par exemple, `0x1c8` est une valeur hexadécimale.
- Utilisez `ParseUint` pour un entier non signé et `Atoi` pour un `int` en base 10.
- Vérifiez l’erreur avant d’utiliser le résultat. Le dernier appel transmet volontairement `"wat"` à `Atoi`.

```go
package main

import (
    "fmt"
    "strconv"
)

func show(value interface{}, err error) {
    if err != nil {
        fmt.Println(err)
        return
    }
    fmt.Println(value)
}

func main() {
    show(strconv.ParseFloat("1.234", 64))
    show(strconv.ParseInt("123", 0, 64))
    show(strconv.ParseInt("0x1c8", 0, 64))
    show(strconv.ParseUint("789", 0, 64))
    show(strconv.Atoi("135"))
    show(strconv.Atoi("wat"))
}
```

Chaque conversion renvoie deux valeurs. En les passant directement à `show`, vous fournissez d’abord la valeur, puis l’erreur. Enregistrez le fichier et exécutez le programme dans le terminal.

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

Comparez la sortie aux six lignes suivantes.

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

La troisième ligne est la valeur décimale de `0x1c8`. La dernière ligne est attendue. Si la première ligne affiche une erreur, vérifiez que vous avez saisi `1.234` avec un point et conservé les guillemets.
