# Разбить на строки

Откройте терминал или сеанс SSH и введите `node`. Разбейте многострочную строку на массив строк с помощью `String.prototype.split()`.

Выражение `/\r?\n/` распознаёт LF и CRLF, но не одиночный CR.

```js
const splitLines = (str) => str.split(/\r?\n/);
```

Если текст заканчивается переводом строки, последним элементом массива будет пустая строка.

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
