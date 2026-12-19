# Alle Array-Elemente mit einem passenden Gegenstück in JavaScript behalten

In diesem Schritt behältst du Objekte, deren `id` mehr als einmal vorkommt. Zwei Objekte können dieselbe ID und trotzdem unterschiedliche Werte haben. Beide Datensätze werden benötigt.

## Unterschiedliche Positionen vergleichen

Speichere die Hilfsfunktion im Terminal in der Übungsdatei `example.js`.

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

Für jedes Element sucht `some` nach mindestens einem passenden Element. Die Bedingung `i !== j` verhindert, dass ein Element zu sich selbst passt. Der Callback erhält zuerst die beiden Werte und danach ihre Indizes. Das äußere `filter` behält jedes Element, für das eine Übereinstimmung gefunden wird.

## Nach ID abgleichen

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

Achte auf beide Datensätze mit der ID `0` in ihrer ursprünglichen Reihenfolge. Die kürzere Eingabe lässt das letzte Objekt weg, sodass jede verbleibende ID nur einmal vorkommt.

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

Die Funktion behält jeden passenden Datensatz. Sie fasst eine Gruppe passender Objekte nicht zu einem einzigen Objekt zusammen. Bei großen Eingaben können die wiederholten Suchen eine quadratische Anzahl von Vergleichen erfordern.
