# Point milieu

Ouvrez le terminal ou une session SSH et saisissez `node` pour tester les exemples.

Décomposez les deux paires de coordonnées en `x1`, `y1`, `x2` et `y2`. Pour trouver le milieu du segment, calculez séparément la moyenne des abscisses et celle des ordonnées.

```js
const midpoint = ([x1, y1], [x2, y2]) => [(x1 + x2) / 2, (y1 + y2) / 2];
```

Passez chaque point sous forme de tableau. Chaque appel renvoie un nouveau tableau contenant les coordonnées du milieu.

```js
midpoint([2, 2], [4, 4]); // [3, 3]
midpoint([4, 4], [6, 6]); // [5, 5]
midpoint([1, 3], [2, 4]); // [1.5, 3.5]
```
