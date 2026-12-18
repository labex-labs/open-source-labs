# 非線形次元削減のためのスペクトラル埋め込み

このステップではスペクトラル埋め込みを使います。グラフラプラシアンの固有ベクトルを使い、各点を2次元で表現します。

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
