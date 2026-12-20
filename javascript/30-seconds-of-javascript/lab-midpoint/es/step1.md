# Punto Medio

Abre la terminal o SSH y escribe `node` para probar los ejemplos.

Desestructura los dos pares de coordenadas en `x1`, `y1`, `x2` e `y2`. Para hallar el punto medio, calcula por separado la media de las dos coordenadas x y la de las dos coordenadas y.

```js
const midpoint = ([x1, y1], [x2, y2]) => [(x1 + x2) / 2, (y1 + y2) / 2];
```

Pasa cada punto como un array. Cada llamada devuelve un nuevo par de coordenadas con el punto medio.

```js
midpoint([2, 2], [4, 4]); // [3, 3]
midpoint([4, 4], [6, 6]); // [5, 5]
midpoint([1, 3], [2, 4]); // [1.5, 3.5]
```
