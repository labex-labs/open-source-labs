# Diviser en lignes

Ouvrez le terminal ou une session SSH et saisissez `node`. Utilisez `String.prototype.split()` pour découper une chaîne multiligne en un tableau de lignes.

L’expression `/\r?\n/` reconnaît LF ou CRLF, mais pas un CR isolé.

```js
const splitLines = (str) => str.split(/\r?\n/);
```

Un saut de ligne final laisse une chaîne vide à la fin du tableau.

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
