# Excluir los valores del array que cumplen la condición

Pasa un predicado `pred` y un array a `reject()`. La función que recibe `Array.prototype.filter()` invierte el resultado de `pred` con `!`, por lo que solo conserva los valores para los que el predicado devuelve `false`.

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

El primer ejemplo excluye los números pares. El segundo excluye las palabras de más de cuatro caracteres.

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
