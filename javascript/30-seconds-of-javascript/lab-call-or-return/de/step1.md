# In JavaScript eine Funktion aufrufen oder einen Wert zurückgeben

In diesem Schritt erstellst du eine Hilfsfunktion, die entweder eine Funktion oder einen einfachen Wert annimmt. Achte auf den Unterschied zwischen einer Funktion, die `1` zurückgibt, und dem Wert `1` selbst.

## Beide Eingabearten behandeln

Erstelle die Übungsdatei `example.js` im Terminal.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

Der Restparameter `...args` sammelt alle Argumente nach dem ersten. Ist `fn` eine normal aufrufbare Funktion, übergibt die Spread-Syntax diese Argumente in ihrer Reihenfolge an die Funktion. Die Hilfsfunktion gibt das Ergebnis des Aufrufs zurück. Andernfalls gibt sie den ursprünglichen Wert zurück und ignoriert zusätzliche Argumente. Verwende hier gewöhnliche Funktionen. Auch ein Klassenkonstruktor hat den Typ `"function"`, lässt sich aber ohne `new` nicht so aufrufen.

## Ergebnisse vergleichen

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

Erwarte der Reihe nach `2`, `1`, `4` und `false`. Der erste Aufruf erhöht seine Eingabe. Der zweite gibt einfach die Zahl zurück. Der dritte prüft die Reihenfolge zweier Argumente. Das letzte Beispiel zeigt, dass ein Wert `false` erhalten bleibt.
