# Das erste Argument finden, das eine JavaScript-Prüfung besteht

In diesem Schritt erstellst du eine Funktion, die fehlende Werte, leere Zeichenfolgen und `NaN` überspringt. Soll sie auch `0` oder `false` überspringen? In dieser Übung sind beide gültig.

## Eine Funktion aus einem Prädikat erstellen

Erstelle die Übungsdatei `example.js` im Terminal.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const coalesceFactory =
  (validator) =>
  (...args) =>
    args.find(validator);

module.exports = coalesceFactory;
JS
```

Die äußere Funktion erhält das Prädikat und gibt eine weitere Funktion zurück. Die zurückgegebene Funktion kann über eine Closure weiterhin auf `validator` zugreifen. Ihr Restparameter sammelt die Argumente in einem Array. Die Methode `find` gibt das erste Element zurück, für das das Prädikat einen wahrheitswertigen Wert liefert. Wenn kein Element passt, wird `undefined` zurückgegeben.

## Zu überspringende Werte auswählen

```bash
node - <<'JS'
const coalesceFactory = require('./example.js');
const customCoalesce = coalesceFactory(
  (v) => ![null, undefined, "", NaN].includes(v)
);
console.log(customCoalesce(undefined, null, NaN, "", "Waldo"));
console.log(customCoalesce(null, 0, 7));
console.log(customCoalesce("", false, true));
console.log(customCoalesce(null, NaN));
JS
```

Erwarte `Waldo`, `0`, `false` und `undefined`, jeweils in einer eigenen Zeile. Die Methode `includes` erkennt auch `NaN`. Das Prädikat lehnt nur die Werte aus der angegebenen Liste ab. Eine Prüfung des Wahrheitswerts des Arguments selbst würde das zweite und dritte Ergebnis fälschlich zurückweisen.
