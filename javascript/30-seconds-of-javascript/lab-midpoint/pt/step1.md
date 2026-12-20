# Ponto Médio

Abra o terminal ou uma sessão SSH e digite `node` para testar os exemplos.

Use a desestruturação para obter `x1`, `y1`, `x2` e `y2` dos dois pares de coordenadas. Para encontrar o ponto médio, calcule separadamente a média das duas coordenadas x e a das duas coordenadas y.

```js
const midpoint = ([x1, y1], [x2, y2]) => [(x1 + x2) / 2, (y1 + y2) / 2];
```

Passe cada ponto como um array. Cada chamada devolve um novo array com as coordenadas do ponto médio.

```js
midpoint([2, 2], [4, 4]); // [3, 3]
midpoint([4, 4], [6, 6]); // [5, 5]
midpoint([1, 3], [2, 4]); // [1.5, 3.5]
```
