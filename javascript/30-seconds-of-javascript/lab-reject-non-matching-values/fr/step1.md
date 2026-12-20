# Exclure les éléments du tableau qui vérifient le prédicat

Passez un prédicat `pred` et un tableau à `reject()`. La fonction transmise à `Array.prototype.filter()` inverse le résultat de `pred` avec `!`. Seules les valeurs pour lesquelles le prédicat renvoie `false` sont conservées.

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

Le premier exemple exclut les nombres pairs. Le second exclut les mots de plus de quatre caractères.

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
