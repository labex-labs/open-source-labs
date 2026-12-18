# Spectral Embedding for Non-linear Dimensionality Reduction

In this step, you will use spectral embedding. It uses eigenvectors of a graph Laplacian to represent points in two dimensions.

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
