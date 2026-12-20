# 行に分割する

ターミナルまたは SSH で `node` と入力します。`String.prototype.split()` を使って複数行の文字列を行ごとの配列に分割します。

正規表現 `/\r?\n/` は LF と CRLF に一致します。単独の CR には一致しません。

```js
const splitLines = (str) => str.split(/\r?\n/);
```

文字列の末尾に改行があると、配列の最後の要素は空文字列になります。

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
