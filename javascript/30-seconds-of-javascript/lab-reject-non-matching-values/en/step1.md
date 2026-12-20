# Reject Matching Array Values

Pass a predicate `pred` and an array to `reject()`. The callback passed to `Array.prototype.filter()` negates the result of `pred` with `!`, so only values for which the predicate returns `false` are kept.

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

The first example excludes even numbers. The second excludes words longer than four characters.

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
