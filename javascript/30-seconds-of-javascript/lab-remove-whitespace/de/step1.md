# Leerzeichen entfernen

Um alle Whitespace-Zeichen aus einer Zeichenkette zu entfernen, können Sie die folgende Funktion verwenden.

- Verwenden Sie `String.prototype.replace()` mit einem regulären Ausdruck, um alle Vorkommen von Whitespace-Zeichen durch eine leere Zeichenkette zu ersetzen.

```js
const removeWhitespace = (str) => str.replace(/\s+/g, "");
```

## Regulären Ausdruck verstehen

- `/\s+/g` setzt sich so zusammen:
  - `\s`: Entspricht jedem Whitespace-Zeichen, etwa Leerzeichen, Tabulatoren und Zeilenumbrüchen.
  - `+`: Entspricht einem oder mehreren Vorkommen des vorherigen Zeichens.
  - `/g`: Globales Flag; erfasst alle Vorkommen in der Zeichenkette, nicht nur das erste.

## Kurzübersicht zu regulären Ausdrücken

Häufige Muster für Whitespace-Zeichen:

- `\s` – entspricht jedem Whitespace-Zeichen (Leerzeichen, Tabulator, Zeilenumbruch)
- `\t` – entspricht Tabulatorzeichen
- `\n` – entspricht Zeilenumbruchzeichen
- `\r` – entspricht Wagenrücklaufzeichen
- `` (Leerzeichen) – entspricht nur Leerzeichen

Zum Beispiel:

```js
removeWhitespace("Lorem ipsum.\n Dolor sit amet. ");
// 'Loremipsum.Dolorsitamet.'

// More examples:
removeWhitespace("Hello    World"); // "HelloWorld"
removeWhitespace("Tab\there\nNew line"); // "TabhereNewline"
```

Öffnen Sie zum Programmieren das Terminal oder eine SSH-Sitzung und geben Sie `node` ein.
