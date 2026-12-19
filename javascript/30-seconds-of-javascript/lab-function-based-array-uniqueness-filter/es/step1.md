# Conservar todos los elementos del array que tengan una coincidencia en JavaScript

En este paso, conservarás los objetos cuyo `id` aparezca más de una vez. Dos objetos pueden compartir un ID y tener valores distintos. Necesitas conservar ambos registros.

## Comparar posiciones distintas

En la terminal, guarda la función auxiliar en el archivo del ejercicio `example.js`.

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

Para cada elemento, `some` busca al menos una coincidencia. La condición `i !== j` impide que un elemento coincida consigo mismo. La función de comparación recibe los dos valores y, después, sus índices. El `filter` externo conserva cada elemento que tiene una coincidencia.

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

Busca los dos registros con ID `0`, en su orden original. La entrada más corta excluye el último objeto, por lo que cada ID restante aparece una sola vez.

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

La función conserva todos los registros que coinciden; no reduce un grupo coincidente a un solo objeto. Para una entrada grande, las búsquedas repetidas pueden requerir un número cuadrático de comparaciones.
