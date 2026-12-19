# Manter todos os elementos com uma correspondência no array em JavaScript

Nesta etapa, você vai manter os objetos cujo `id` aparece mais de uma vez. Dois objetos podem ter o mesmo ID e ainda assim conter valores diferentes. Você precisa dos dois registros.

## Comparar posições diferentes

No terminal, salve a função auxiliar no arquivo `example.js` do exercício.

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUniqueBy = (arr, fn) =>
  arr.filter((v, i) =>
    arr.some((x, j) => i !== j && fn(v, x, i, j))
  );

module.exports = filterUniqueBy;
JS
```

Para cada elemento, `some` procura pelo menos uma correspondência. A condição `i !== j` impede que um elemento corresponda a si mesmo. O callback recebe os dois valores seguidos de seus índices. O método `filter` externo mantém cada elemento que tenha um correspondente.

## Comparar por ID

```bash
node - <<'JS'
const filterUniqueBy = require('./example.js');
const rows = [
  { id: 0, value: 'a' },
  { id: 1, value: 'b' },
  { id: 2, value: 'c' },
  { id: 3, value: 'd' },
  { id: 0, value: 'e' }
];
const byId = (a, b) => a.id === b.id;
console.log(filterUniqueBy(rows, byId));
console.log(filterUniqueBy(rows.slice(0, 4), byId));
JS
```

Confira se os dois registros com ID `0` aparecem na ordem original. A entrada mais curta exclui o último objeto, de modo que cada ID restante aparece uma única vez.

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

A função mantém todos os registros correspondentes, sem reduzir um grupo a um único objeto. Para entradas grandes, as buscas repetidas podem exigir um número de comparações que cresce de forma quadrática.
