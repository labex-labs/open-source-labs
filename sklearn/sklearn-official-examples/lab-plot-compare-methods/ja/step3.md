# Isomap 埋め込み

このステップではIsomapを実行します。Isomapは、近傍グラフ上の経路をたどり、多様体に沿った距離を推定します。`p=1` は局所距離の計算にマンハッタン距離を指定します。

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
