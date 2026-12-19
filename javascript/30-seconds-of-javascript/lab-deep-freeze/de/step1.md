# Verschachtelte JavaScript-Objekte und Arrays tief einfrieren

In diesem Schritt prüfst du, ob das Einfrieren eines Arrays auch ein darin enthaltenes Array schützt. Ein einzelner Aufruf von `Object.freeze()` friert nur sein Argument ein. Das verschachtelte Array ist ein eigenes Objekt.

## Jedes verschachtelte Objekt besuchen

Erstelle die Übungsdatei `example.js` im Terminal. Verwende gewöhnliche Datenobjekte und Arrays, deren verschachtelte Werte unter aufzählbaren Zeichenfolgenschlüsseln gespeichert sind.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
function deepFreeze(value, seen = new WeakSet()) {
  if (value === null || typeof value !== "object" || seen.has(value)) {
    return value;
  }
  seen.add(value);
  for (const key of Object.keys(value)) {
    deepFreeze(value[key], seen);
  }
  return Object.freeze(value);
}

module.exports = deepFreeze;
JS
```

Die erste Prüfung überspringt `null` und primitive Werte. Das `WeakSet` speichert jedes Objekt, bevor dessen untergeordnete Werte besucht werden. So kann ein Zirkelverweis die Funktion nicht endlos wieder zum selben Objekt zurückführen. Die Schleife durchläuft die eigenen, aufzählbaren Zeichenfolgenschlüssel, die `Object.keys()` liefert. Verschachtelte Werte unter Symbolen oder nicht aufzählbaren Schlüsseln sind nicht Teil dieses Beispiels.

## Beide Ebenen im Strict Mode testen

Führe den folgenden Befehl aus. Die erste Zeile des JavaScript-Programms aktiviert den Strict Mode. Jede Zuweisung hat einen eigenen Fehlerhandler, damit der zweite Test auch nach dem ersten Fehler ausgeführt wird.

```bash
node - <<'JS'
"use strict";
const deepFreeze = require("./example.js");
const val = deepFreeze([1, [2, 3]]);
try { val[0] = 3; } catch (error) { console.log(error.name); }
try { val[1][0] = 4; } catch (error) { console.log(error.name); }
console.log(JSON.stringify(val));
JS
```

Erwartet werden zwei abgewiesene Zuweisungen und anschließend das unveränderte Array.

```text
TypeError
TypeError
[1,[2,3]]
```

Der erste `TypeError` betrifft das äußere Array. Der zweite zeigt, dass auch das verschachtelte Array eingefroren ist. Ohne Strict Mode können diese Schreibversuche stillschweigend fehlschlagen.
