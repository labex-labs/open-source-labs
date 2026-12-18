# 多维缩放

本步骤将运行多维缩放（MDS），它尝试保留点与点之间的成对距离。迭代次数上限会限制计算量，也可能使算法在收敛前停止。

```python
md_scaling = manifold.MDS(
    n_components=n_components,
    max_iter=50,
    n_init=4,
    random_state=0,
    normalized_stress=False,
)
S_scaling = md_scaling.fit_transform(S_points)
```
