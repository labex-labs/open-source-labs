# Dividir em Linhas

Abra o terminal ou uma sessão SSH e digite `node`. Use `String.prototype.split()` para dividir uma string de várias linhas em um array de linhas.

A expressão `/\r?\n/` reconhece LF e CRLF, mas não um CR isolado.

```js
const splitLines = (str) => str.split(/\r?\n/);
```

Uma quebra de linha no fim do texto deixa uma string vazia no final do array.

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
