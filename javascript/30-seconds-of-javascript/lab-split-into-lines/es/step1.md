# Dividir en Líneas

Abre la terminal o SSH y escribe `node`. Usa `String.prototype.split()` para dividir una cadena multilínea en un array de líneas.

La expresión `/\r?\n/` reconoce LF y CRLF, pero no un CR aislado.

```js
const splitLines = (str) => str.split(/\r?\n/);
```

Un salto de línea final deja una cadena vacía al final del array.

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
