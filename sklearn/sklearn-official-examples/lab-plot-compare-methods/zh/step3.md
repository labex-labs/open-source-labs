# Isomap 嵌入

本步骤将运行 Isomap。它通过邻域图中的路径来估计流形上的距离。参数 `p=1` 表示局部距离度量采用曼哈顿距离。

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
