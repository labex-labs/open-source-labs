# Isomap Embedding

In this step, you will run Isomap. It estimates distances along the manifold using paths through a neighborhood graph. The value `p=1` selects Manhattan distance for the local metric.

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
