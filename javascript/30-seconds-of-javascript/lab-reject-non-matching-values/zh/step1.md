# 排除数组中符合条件的值

将判断函数 `pred` 和数组传给 `reject()`。传给 `Array.prototype.filter()` 的回调用 `!` 对 `pred` 的结果取反，因此只保留判断结果为 `false` 的值。

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

第一个示例排除偶数。第二个示例排除长度超过四个字符的单词。

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
