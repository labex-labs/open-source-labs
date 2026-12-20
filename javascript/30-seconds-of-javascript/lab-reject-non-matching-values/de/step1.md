# Passende Array-Elemente ausschließen

Übergeben Sie `reject()` ein Prädikat `pred` und ein Array. Der Callback von `Array.prototype.filter()` kehrt das Ergebnis von `pred` mit `!` um. So bleiben nur Werte erhalten, für die das Prädikat `false` liefert.

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

Das erste Beispiel schließt gerade Zahlen aus, das zweite Wörter mit mehr als vier Zeichen.

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
