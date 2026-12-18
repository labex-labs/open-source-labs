# 用于非线性降维的谱嵌入

本步骤将使用谱嵌入。它通过图拉普拉斯矩阵的特征向量来表示二维空间中的各个点。

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
