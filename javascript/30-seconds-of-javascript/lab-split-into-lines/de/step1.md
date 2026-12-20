# In Zeilen aufteilen

Öffnen Sie das Terminal oder eine SSH-Sitzung und geben Sie `node` ein. Zerlegen Sie eine mehrzeilige Zeichenkette mit `String.prototype.split()` in ein Array von Zeilen.

Der Ausdruck `/\r?\n/` erkennt LF und CRLF, aber kein einzelnes CR.

```js
const splitLines = (str) => str.split(/\r?\n/);
```

Ein abschließender Zeilenumbruch erzeugt am Ende des Arrays eine leere Zeichenkette.

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
