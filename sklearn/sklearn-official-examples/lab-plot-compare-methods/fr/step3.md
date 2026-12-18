# Plongement Isomap

Dans cette étape, vous allez exécuter Isomap. Cette méthode estime les distances le long de la variété en suivant des chemins dans un graphe de voisinage. La valeur `p=1` choisit la distance de Manhattan comme métrique locale.

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
