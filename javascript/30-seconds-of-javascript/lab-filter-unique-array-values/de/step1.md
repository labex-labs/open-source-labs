# Wiederholte Array-Werte in JavaScript einmal auflisten

In diesem Schritt vergleichst du die erste und letzte Position jedes Werts und gibst nur die unterschiedlichen Werte aus, die mehr als einmal vorkommen. Welche Werte bleiben bei `[1, 2, 2, 3, 4, 4, 5]` übrig?

## Wiederholte Werte finden

Erstelle im Terminal im Projektverzeichnis die Datei `example.js`. Diese Datei wird für die Übung verwendet.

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

Ein `Set` enthält jeden Wert einmal und bewahrt dabei die Reihenfolge des ersten Auftretens. Mit dem Spread-Operator wird daraus ein Array. Vergleiche für jeden Wert `indexOf` und `lastIndexOf` im ursprünglichen Array. Unterschiedliche Positionen bedeuten, dass der Wert mindestens zweimal vorkommt. Diese Variante funktioniert mit Zeichenfolgen und endlichen Zahlen. Wiederholte `NaN`-Werte erkennt sie nicht, weil beide Suchmethoden `-1` zurückgeben.

## Ergebnis prüfen

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

Erwarte die folgenden Arrays in dieser Reihenfolge.

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

Die zweite Eingabe enthält drei Kopien von `4`. In der Ausgabe erscheint `4` nur einmal und vor `2`, weil es in der Eingabe zuerst vorkommt. Das letzte Array enthält keine wiederholten Werte. Bewahre die Datei für die Überprüfung auf.
