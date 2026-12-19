# Conserver chaque élément de tableau ayant un correspondant en JavaScript

Dans cette étape, vous conserverez les objets dont `id` apparaît plusieurs fois. Deux objets peuvent partager un ID tout en ayant des valeurs différentes. Les deux enregistrements doivent être gardés.

## Comparer des positions différentes

Dans le terminal, enregistrez le helper dans le fichier d’exercice `example.js`.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUniqueBy = (arr, fn) =>
  arr.filter((v, i) =>
    arr.some((x, j) => i !== j && fn(v, x, i, j))
  );

module.exports = filterUniqueBy;
JS
```

Pour chaque élément, `some` recherche au moins une correspondance. La condition `i !== j` empêche un élément de correspondre à lui-même. La fonction de rappel reçoit les deux valeurs, puis leurs index. Le `filter` extérieur conserve chaque élément qui a une correspondance.

## Comparer les ID

```bash
node - <<'JS'
const filterUniqueBy = require('./example.js');
const rows = [
  { id: 0, value: 'a' },
  { id: 1, value: 'b' },
  { id: 2, value: 'c' },
  { id: 3, value: 'd' },
  { id: 0, value: 'e' }
];
const byId = (a, b) => a.id === b.id;
console.log(filterUniqueBy(rows, byId));
console.log(filterUniqueBy(rows.slice(0, 4), byId));
JS
```

Vérifiez que les deux enregistrements ayant l’ID `0` sont présents dans leur ordre d’origine. L’entrée plus courte exclut le dernier objet ; chaque ID restant n’apparaît donc qu’une fois.

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

La fonction conserve chaque enregistrement correspondant. Elle ne réduit pas un groupe correspondant à un seul objet. Pour une grande entrée, les recherches répétées peuvent nécessiter un nombre quadratique de comparaisons.
