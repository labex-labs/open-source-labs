# 拆分为行

打开终端或 SSH，输入 `node`。使用 `String.prototype.split()` 将多行字符串拆分为按行排列的数组。

正则表达式 `/\r?\n/` 匹配 LF 或 CRLF，不匹配单独的 CR。

```js
const splitLines = (str) => str.split(/\r?\n/);
```

如果字符串以换行符结尾，数组的最后一个元素就是空字符串。

```js
splitLines("This\nis a\nmultiline\nstring.\n");
// ['This', 'is a', 'multiline', 'string.' , '']
```
