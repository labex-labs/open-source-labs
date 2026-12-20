# Split Into Lines

Open Terminal/SSH and enter `node`. Use `String.prototype.split()` to turn a multiline string into an array of lines.

The expression `/\r?\n/` matches LF or CRLF, but not a lone CR.

```js
const splitLines = (str) => str.split(/\r?\n/);
```

A final line break leaves an empty string at the end of the array.

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
