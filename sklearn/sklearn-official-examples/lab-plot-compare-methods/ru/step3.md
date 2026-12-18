# Встраивание методом Isomap

На этом шаге запустите Isomap. Метод оценивает расстояния вдоль многообразия по путям в графе соседства. Значение `p=1` задаёт манхэттенскую метрику для локального расстояния.

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
