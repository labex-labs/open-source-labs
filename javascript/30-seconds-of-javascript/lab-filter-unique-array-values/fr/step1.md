# Lister une seule fois les valeurs répétées d’un tableau JavaScript

Dans cette étape, vous comparerez les premières et dernières positions de chaque valeur et ne renverrez que celles dont le nombre d’occurrences est supérieur à un. Pour `[1, 2, 2, 3, 4, 4, 5]`, quelles valeurs doivent rester ?

## Repérer les valeurs répétées

Dans le répertoire du projet, créez `example.js` dans le terminal. Ce fichier servira à l’exercice.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUnique = (arr) => {
  return [...new Set(arr)].filter(
    value => arr.indexOf(value) !== arr.lastIndexOf(value)
  );
};

module.exports = filterUnique;
JS
```

Un `Set` conserve une copie de chaque valeur, dans l’ordre de sa première apparition. L’opérateur de décomposition le transforme en tableau. Pour chaque valeur, comparez `indexOf` et `lastIndexOf` dans le tableau d’origine. Des positions différentes indiquent que la valeur apparaît au moins deux fois. Cette version fonctionne avec les chaînes et les nombres finis. Elle ne détecte pas les valeurs `NaN` répétées, car les deux recherches renvoient `-1`.

## Vérifier le résultat

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

Les tableaux suivants doivent s’afficher dans cet ordre.

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

Le deuxième tableau d’entrée contient trois occurrences de `4`. La sortie n’en contient qu’une, avant `2` parce que `4` apparaît d’abord dans l’entrée. Le dernier tableau ne contient aucune valeur répétée. Conservez le fichier pour la vérification.
