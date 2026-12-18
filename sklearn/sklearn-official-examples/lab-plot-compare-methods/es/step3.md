# Incrustación Isomap

En este paso ejecutarás Isomap. El método estima las distancias a lo largo de la variedad mediante rutas en un grafo de vecindarios. El valor `p=1` selecciona la distancia de Manhattan como métrica local.

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
