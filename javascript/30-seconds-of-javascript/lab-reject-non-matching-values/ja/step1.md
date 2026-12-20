# 条件に一致する配列要素を除外する

`reject()` に述語関数 `pred` と配列を渡します。`Array.prototype.filter()` のコールバックで `!` を使って `pred` の結果を反転するため、述語が `false` を返す値だけが残ります。

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

最初の例では偶数を、次の例では 4 文字を超える単語を除外します。

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
