# Listar uma única vez cada valor repetido de um array em JavaScript

Nesta etapa, você vai comparar a primeira e a última posição de cada valor e retornar apenas os valores distintos que aparecem mais de uma vez. Para `[1, 2, 2, 3, 4, 4, 5]`, quais valores devem permanecer?

## Encontrar os valores repetidos

No terminal, crie `example.js` no diretório do projeto. Esse arquivo será usado no exercício.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUnique = (arr) => {
  return [...new Set(arr)].filter(
    value => arr.indexOf(value) !== arr.lastIndexOf(value)
  );
};

module.exports = filterUnique;
JS
```

Um `Set` mantém uma cópia de cada valor na ordem da primeira ocorrência. O operador de espalhamento o transforma em um array. Para cada valor, compare os resultados de `indexOf` e `lastIndexOf` no array original. Posições diferentes indicam que o valor aparece pelo menos duas vezes. Esta versão funciona com strings e números finitos. Ela não detecta ocorrências repetidas de `NaN` porque ambas as buscas retornam `-1`.

## Conferir o resultado

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

Você deve obter estes arrays, nesta ordem.

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

A segunda entrada contém três ocorrências de `4`. Esse valor aparece uma única vez na saída e vem antes de `2` porque apareceu primeiro na entrada. O último array não tem valores repetidos. Guarde o arquivo para a verificação.
