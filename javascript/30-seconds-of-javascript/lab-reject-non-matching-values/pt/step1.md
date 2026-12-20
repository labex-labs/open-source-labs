# Excluir os valores do array que atendem à condição

Passe um predicado `pred` e um array para `reject()`. A função passada a `Array.prototype.filter()` inverte o resultado de `pred` com `!`. Assim, só permanecem os valores para os quais o predicado retorna `false`.

```js
const reject = (pred, array) => array.filter((...args) => !pred(...args));
```

O primeiro exemplo exclui os números pares. O segundo exclui as palavras com mais de quatro caracteres.

```js
reject((x) => x % 2 === 0, [1, 2, 3, 4, 5]); // [1, 3, 5]
reject((word) => word.length > 4, ["Apple", "Pear", "Kiwi", "Banana"]);
// ['Pear', 'Kiwi']
```
